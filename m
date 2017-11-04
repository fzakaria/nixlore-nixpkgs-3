From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Sat, 04 Nov 2017 01:03:29 +0000
Message-ID: <17943.c341860410@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-341860410
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I've been digging a bit into the user session dbus in NixOS. I think it is pretty broken at the moment, in particular w.r.t activating systemd services and interacting with systemd. Warning, wall of text incoming!

For example, I'd like to use the `--wait` option but `systemctl --user --wait start xyz.service` will error out with

    Process org.freedesktop.systemd1 exited with status 1

just like `dbus-update-activation-environment --systemd --all` does. Further when Dunst (my notification daemon) gets dbus activated I get a `dunst` process but it is not run through the corresponding service file:
```console
$ systemctl --user is-active dunst.service
inactive
$ ps ax | grep dunst
13823 ?        Sl     0:00 /nix/store/dsjzddn5q3bxliws90mc70kgcz6rdwnx-dunst-1.2.0/bin/dunst
$
```
We can try changing `/etc/dbus-1/session.conf` to have `<listen>unix:runtime=yes</listen>` instead of `<listen>unix:tmpdir=/tmp</listen>`. Then dbus will create a socket at `$XDG_RUNTIME_DIR/bus`, just like systemd expects. But, alas, since dbus by default is started with the X session using `dbus-launch` it is too late for systemd to get in. Fortunately we can reexec the user systemd to recover the functionality:
```console
$ systemctl --user --wait start random-background.service
Failed to enable subscription: Process org.freedesktop.systemd1 exited with status 1
$ dbus-update-activation-environment --systemd --all
dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
$ nix-shell -p qt5.qttools.bin --run qdbus | grep systemd1
$ systemctl --user daemon-reexec
$ nix-shell -p qt5.qttools.bin --run qdbus | grep systemd1
 org.freedesktop.systemd1
$ systemctl --user --wait start random-background.service
$ dbus-update-activation-environment --systemd --all
$
```
Not very convenient but it works, sort of. The issue of service activation still remains and we still get the same result with Dunst. Basically, the issue here seems to be that `dbus-launch` doesn't start `dbus-daemon` with the `--systemd-activation` option. The only reasonable solution to this seems to be moving to a socket activated dbus service.

So I add `services.dbus.socketActivated = true;` to my system configuration. Now, things are fine and dandy:
```console
$ systemctl --user --wait start random-background.service
$ dbus-update-activation-environment --systemd --all
$ ps ax | grep dunst
18349 ?        Ssl    0:00 /nix/store/dsjzddn5q3bxliws90mc70kgcz6rdwnxdunst-1.2.0/bin/dunst
$ systemctl --user is-active dunst.service
active
$ gnome-terminal
Error creating terminal: The name org.gnome.Terminal was not provided by any .service files
$ # Damn!
```
So, dbus can't find the dbus service file since it is in `~/.nix-profile/share/dbus-1/services` and for whatever reason it wasn't enough to do `dbus-update-activation-environment` for it to honor `XDG_DATA_DIRS`. I don't know if this is expected or not. In any case lets set this variable earlier in the login process by putting `XDG_DATA_DIRS DEFAULT=@{HOME}/.nix-profile/share` in `~/.pam_environment` (putting it in `environment.sessionVariables` didn't work because the opengl module insisted on having sole access to `XDG_DATA_DIRS`):
```console
$ gnome-terminal
Error constructing proxy for org.gnome.Terminal:/org/gnome/Terminal/Factory0: Error calling StartServiceByName for org.gnome.Terminal: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-terminal-server.service not found
$ # Double damn!
```
So, as it turns out, the service providing `org.gnome.Terminal` gets installed to `~/.nix-profile/lib/systemd/user` and systemd hasn't been told to look for services there! Since systemd honors `XDG_DATA_DIRS` we'll update `~/.pam_environment` to

    XDG_DATA_DIRS DEFAULT=@{HOME}/.nix-profile/share:@{HOME}/.nix-profile/lib

and logging out and back in (for the nth time) gives us
```console
$ gnome-terminal
$ ps ax | grep gnome-terminal-server
21263 ?        Ssl    0:00 /nix/store/cjzl5z8c372l2iarx04vw1d4cg9jmvxm-gnome-terminal-3.24.2/libexec/gnome-terminal-server
$ systemctl --user is-active gnome-terminal-server.service active
active
$ # Success!
```
From what I can tell everything now works :-)

My conclusions from this little adventure is that the current default dbus setup causes pretty severe loss in functionality. To fix this NixOS should move to dbus socket activation by default (or even completely remove non-socket activated session dbus).

But, as illustrated above, it is not enough to just change the default value of the `services.dbus.socketActivated` option, we should also make sure that the XDG variables are set by PAM, not just in `/etc/profile`. Unfortunately, having `~/.nix-profile/lib` in `XDG_DATA_DIRS` seems a bit too general. I'm not sure what would be the best way to avoid it, perhaps patching systemd or setting up a symlink `~/.nix-profile/share/systemd` that points to `~/.nix-profile/lib/systemd`?

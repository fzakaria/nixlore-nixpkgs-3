From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: First call to D-Bus services fail
Date: Sat, 28 Sep 2019 07:52:17 +0000
Message-ID: <69788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69788
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm not sure if this holds for all D-Bus services, but at least two services have this issue: gnome-keyring and kbdd. When I run a command that uses the D-Bus service, the command fails if the D-Bus service hadn't been used before during this login session. If I run the command again immediately, it succeeds.

I believe this is related to https://github.com/NixOS/nixpkgs/issues/69368 where the exact same thing happens for Network Manager instead of git when trying to access the GNOME Keyring for WLAN credentials.


**To Reproduce**

This demonstrates using `org.freedesktop.secrets` for getting username+password for git from GNOME Keyring.

```
    security.pam.services = {
      gdm.enableGnomeKeyring = true;
      kdm.enableGnomeKeyring = true;
      lightdm.enableGnomeKeyring = true;
      sddm.enableGnomeKeyring = true;
      slim.enableGnomeKeyring = true;
    };
    services.gnome3.gnome-keyring.enable = true;
    environment.systemPackages = with pkgs; [
      gnome3.seahorse
      gitAndTools.gitFull
    ];
```

Use `org.freedesktop.secrets` for git by having the following in `~/.gitconfig`:
```
...
[credential]
        helper = /run/current-system/sw/bin/git-credential-libsecret
...
```

1. Make sure other processes aren't going to call `org.freedesktop.secrets` D-Bus. For instance, Network Manager might do that. In that case, you can log in first so that the Network Manager connects, then log out and log back in. Now, Network Manager didn't need to get any secrets during the latter login because the network was already connected.

2. Open `seahorse` to confirm that `Login` is unlocked but `Default keyring` is locked. If this is not the case, something has already unlocked the `Default keyring` and you probably won't be able to reproduce this issue. If `Login` is locked, then perhaps your display manager didn't unlock the keyring automatically on login or you have a different password for the keyring than for login.

2. Use git to pull from some private repository that requires login. I assume that you already have the login information stored in the keyring. Instead of just authenticating automatically, a `SSH_ASKPASS` dialog pops up and asks for username and password. Do not enter these. Just press Esc to kill the dialog. It will then ask for the authentication information from the terminal. Do not enter these, just kill with Ctrl+c.

3. If you look at Seahorse now, you should see that the Default keyring has been unlocked.

4. Run `git pull` again and it works without asking for any username or password. It gets those from the keyring automatically.

Now, why did the first `git pull` fail to use the keyring although it unlocks it, and the second `git pull` works correctly?

The kbdd issue can be replicated as follows. Define the D-Bus and two keyboard layouts so there's something to switch between:

```
  kbdd-daemon = pkgs.writeTextFile {
    name = "kbdd-daemon";
    destination = "/share/dbus-1/services/ru.gentoo.KbddService.service";
    text = ''
      [D-BUS Service]
      Name=ru.gentoo.KbddService
      Exec=${pkgs.kbdd}/bin/kbdd --nodaemon
      SystemdService=kbdd.service
    '';
  };
  services.xserver.layout = "fi,us";
  environment.systemPackages = with pkgs; [
    kbdd-daemon
  ];
```

After login, open a terminal. Check which keyboard layout you have. Then, run:
```
dbus-send --dest=ru.gentoo.KbddService /ru/gentoo/KbddService ru.gentoo.kbdd.prev_layout
```
Check whether the keyboard layout switched. It didn't although it should've. Run the command again, and now it'll switch. Every call will now switch the layout, only the first one failed.

**Expected behavior**

The first use of the D-Bus services like org.freedesktop.secrets should work.

In particular, in the example, the first `git pull` should have used the keyring. Now it just unlocked it but failed to get the credentials. For the kbdd example, the first `dbus-send` should have switched the layout. Now only the following calls switched the layout.

**Metadata**

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03.git.0adcf14 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69788

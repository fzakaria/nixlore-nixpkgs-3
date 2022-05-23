From: "atisharma" <atisharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues starting gnome-keyring outside MATE or GNOME
Date: Mon, 23 May 2022 09:47:34 +0000
Message-ID: <61539.c1134443241@nixpkgs.nixlore.dev>
In-Reply-To: <61539@nixpkgs.nixlore.dev>
References: <61539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61539#issuecomment-1134443241
X-GitHub-Login: atisharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still an issue. I have basically the same problem in sway + sddm trying to start gnome-calendar (NixOS stable).

```
$ journalctl --user -u dbus -f
-- Journal begins at Wed 2022-02-23 22:38:29 GMT. --
May 23 10:34:48 jupiter gcr-prompter[81680]: cannot open display: 
May 23 10:34:48 jupiter dbus-daemon[16734]: [session uid=1001 pid=16734] Activated service 'org.gnome.keyring.SystemPrompter' failed: Process org.gnome.keyring.SystemPrompter exited with status 1
May 23 10:34:48 jupiter gnome-keyring-daemon[18950]: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
May 23 10:34:48 jupiter .gnome-keyring-[18950]: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
May 23 10:34:59 jupiter dbus-daemon[16734]: [session uid=1001 pid=16734] Activating service name='org.gnome.keyring.SystemPrompter' requested by ':1.7' (uid=1001 pid=18950 comm="/nix/store/2hs8yxxl7gh1n94mni87kdfi7gyni0nk-gnome-" label="kernel")
May 23 10:34:59 jupiter org.gnome.keyring.SystemPrompter[85780]: Unable to init server: Could not connect: Connection refused
May 23 10:34:59 jupiter gcr-prompter[85780]: cannot open display: 
May 23 10:34:59 jupiter dbus-daemon[16734]: [session uid=1001 pid=16734] Activated service 'org.gnome.keyring.SystemPrompter' failed: Process org.gnome.keyring.SystemPrompter exited with status 1
May 23 10:34:59 jupiter gnome-keyring-daemon[18950]: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
May 23 10:34:59 jupiter .gnome-keyring-[18950]: couldn't create system prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
```

with, in my config,
```
  programs.evolution.enable = true;
  services.gnome = {
    evolution-data-server.enable = true;
    gnome-online-accounts.enable = true;
    gnome-keyring.enable = true;
    gnome-settings-daemon.enable = true;
  };

  programs.dconf.enable = true;
  security.pam.services.xdm.enableGnomeKeyring = true;
  services.udev.packages = with pkgs; [ gnome3.gnome-settings-daemon ];
```

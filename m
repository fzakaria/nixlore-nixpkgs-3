From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user timers will not start
Date: Tue, 28 Mar 2023 03:05:28 +0000
Message-ID: <22807.c1486137723@nixpkgs.nixlore.dev>
In-Reply-To: <22807@nixpkgs.nixlore.dev>
References: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807#issuecomment-1486137723
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo @lucasew Your original code is perfectly ok. The reason for this timer to fail is because at some point you did this: `systemctl --user enable backup.timer` . This installs a COPY of the timer into `~/.config/systemd/user` as a hook. This is the way of other OSes, but not NixOS. Because, the moment you do this, the old copy will persist in said directory and will permanently override any changes you do from `configuration.nix`. Regardless of changes you do to in configuration.nix, the old version of timer will override and spill same errors (if it had errors at the time of running enable command).

The solution is:
- never invoke `$ systemctl --user enable backup.timer` on NixOS, NixOS never activates this
- remove all old versions from `$ rm ~/.config/systemd/user/*` 
- do `# nixos-rebuild -Q switch`

After reboot, your timer should work. No need to remove Persistent or WakeSystem.

To get which timers are run by the user do this: `$ systemctl --user list-timers --all`
To get a list of all user-space timers/services on the machine, do this: `$ ls -1 /nix/store/*-user-units/*.{timer,service} | less`. This is where NixOS stores user timers/services, they are never invoked from within user directory (unless user makes his own, outside of configuration.nix).

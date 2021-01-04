From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Mon, 04 Jan 2021 09:03:56 +0000
Message-ID: <57602.c753851568@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-753851568
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have been experimenting with Sway for a while so I would like to share some feedback. I am currently using NixOS 20.09 and GDM as the login manager. Things mostly work, the one thing that I find problematic is the setup of environment variables.

More specifically, when enabling Sway with no customization, simply by saying `programs.sway.enable = true` in `configuration.nix`, the session is started without reading `/etc/profile` nor `~/.profile`, so Sway itself and anything it launches ignores any session configuration found in those places. This can be problematic when some variables need to be set up, especially `PATH`. Besides, when starting terminals, these profiles are not read either because they are not login shells.

My current way out of this problem is to enable Sway this way:
```
    programs.sway = {
      enable = true;
      extraSessionCommands = ''
        source /etc/profile
        test -f $HOME/.profile && source $HOME/.profile
        export MOZ_ENABLE_WAYLAND=1
        systemctl --user import-environment
      '';
      wrapperFeatures.gtk = true;
    };
```

I also tried using the `systemd` approach of putting files in `~/.config/environment.d/` and it works for all variables except for `PATH` which apparently gets reinitialized before starting the session. Besides, this approach induces some redundancy with `~/.profile` (unless `environment.d` is somehow used also for login shells).

I would be interested if there are better ways to proceed.

For what it's worth, Gnome session on Wayland apparently does read `/etc/profile` and `~/.profile` at some point.

A few other random thoughts while I am at it:

- The startup sequence for Wayland sessions is a mystery. Is there any standard that would specify what should happen when logging into a session through a Wayland compositor, particulary regarding the role of the login manager vs the role of the compositor ?
- The [NixOS wrapper for Sway](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/sway/wrapper.nix) apparently hard-codes the path to `swaybg` in `PATH`. That makes no sense to me. What is so special about `swaybg` that it has to get special treatment this way ? Before fumbling with `extraSessionCommands`, this weird `PATH` was inherited by anything launched from Sway.
- What is the point of the option `programs.sway.extraPackages` ? Are these packages somehow integrated into the Sway setup or are they just installed like those in `environment.systemPackages` ?

From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] light-locker (lockscreen for lightdm)
Date: Mon, 30 Nov 2015 01:08:49 +0000
Message-ID: <11338.c160491542@nixpkgs.nixlore.dev>
In-Reply-To: <11338@nixpkgs.nixlore.dev>
References: <11338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11338#issuecomment-160491542
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tip for those who want system-wide default to `xscreensaver` with ability to "switch user" without logging off:
``` nix
      displayManager = {
        lightdm.enable = true;
        sessionCommands = ''
          ${pkgs.xorg.xrdb}/bin/xrdb -merge <(echo xscreensaver\*newLoginCommand: ${pkgs.lightdm}/bin/dm-tool switch-to-greeter)
          ${pkgs.xscreensaver}/bin/xscreensaver -no-splash &
          ${pkgs.xss-lock}/bin/xss-lock -- ${pkgs.xscreensaver}/bin/xscreensaver-command -lock &
        '';
      };
```

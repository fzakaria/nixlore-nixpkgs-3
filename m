From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #81873: xsession file generated for xmonad blocks on xmonad if the configuration is set
Date: Sun, 15 Mar 2020 18:21:13 +0000
Message-ID: <81876.c599246017@nixpkgs.nixlore.dev>
In-Reply-To: <81876@nixpkgs.nixlore.dev>
References: <81876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81876#issuecomment-599246017
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

export commands in between the xmonad command and desktop session command seem to not get exported!

check it by implementing the below code in configuration.nix

         
```
      services.xserver.windowManager.session = mkForce [{
        name = "xmonad";
        start = if (cfg.config != null) then ''
           ${xmonadBin} &
           waitPID = $!
        '' else ''
           systemd-cat -t xmonad ${xmonad}/bin/xmonad & 
           waitPID = $!
        '';
      }];
```
I think we should fix the below part to make export commands be on top of xmonad command and desktop session command. Or there might be better solution to this! Is it possible to make export commands in between other commands?

https://github.com/NixOS/nixpkgs/blob/e7f2ad0db9d9fc281539e8104f1799fd7eb7a511/nixos/modules/services/x11/display-managers/default.nix#L385-L400

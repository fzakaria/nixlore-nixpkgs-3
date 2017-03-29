From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding fvwm to the list of available window managers. [needs attention]
Date: Wed, 29 Mar 2017 11:22:54 +0000
Message-ID: <24435.c290060545@nixpkgs.nixlore.dev>
In-Reply-To: <24435@nixpkgs.nixlore.dev>
References: <24435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24435#issuecomment-290060545
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, you can do this yourself (as I have been):
```
    services.xserver.desktopManager.default = "fvwm";
    services.xserver.desktopManager.session =
      [ { manage = "desktop";
          name = "fvwm";
          start = ''
            ${fvwm}/bin/fvwm &
            waitPID=$!
          '';
        }
      ];
```
However, now that I'm not just getting started with Nix, I should really commit that...  I'll add it as my next nixpkgs TODO.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Tue, 03 Dec 2019 22:56:19 +0000
Message-ID: <74242.rc353467411@nixpkgs.nixlore.dev>
In-Reply-To: <74242.patch.f7737be4e168@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.patch.f7737be4e168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r353467411
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,79 @@
> [...]
> +        bgSupport = true;
> +        start = ''
> +          ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-common}/bin/cinnamon-session-cinnamon2d &
> +          waitPID=$!
> +        '';
> +      }
> +    ];
> +  };

I'm assuming that cinnamon has some sort of upstream xsession file?
Then we could use `services.xserver.displayManager.extraSessionFilePackages` and not create a session manually.

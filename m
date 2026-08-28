From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Fri, 28 Aug 2026 00:15:38 +0000
Message-ID: <555829.rc3876840110@nixpkgs.nixlore.dev>
In-Reply-To: <555829.patch.651b66243012@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.patch.651b66243012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3876840110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828001538.SlKIiQUX4qEq7LzgX1ijxXvGtObvV-8ppGyCk0XMSqY@z>

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +          material-symbols
> +          rubik
> +          nerd-fonts.caskaydia-cove
> +          nerd-fonts.jetbrains-mono
> +        ];
> +      })
> +
> +      (lib.mkIf cfg.recommendedServices.enable {

```suggestion
```
Those are all mkDefault, so people can turn them off if they do not want one of the services but halfing features not working sounds like a bad idea.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Fri, 10 Jul 2020 18:04:41 +0000
Message-ID: <85065.rc452994316@nixpkgs.nixlore.dev>
In-Reply-To: <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev> <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#discussion_r452994316
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -332,12 +332,45 @@ in
> [...]
> +              description = ''
> +                User to be used for the automatic login.
> +              '';
> +            };
> +          };
> +        };
> +
> +        default = {};

@volth I had to opt to use the submodule because I couldn't reference it in the manual without that type.

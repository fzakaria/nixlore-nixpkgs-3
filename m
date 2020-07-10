From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Fri, 10 Jul 2020 20:00:29 +0000
Message-ID: <85065.rc453051756@nixpkgs.nixlore.dev>
In-Reply-To: <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev> <85065.patch.490cd7889e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#discussion_r453051756
X-GitHub-Login: jtojnar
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

It is more of addressing issue. Options have anchor assigned but arbitrary attributes on the option path do not. I usually address a group by linking to its `enable` option when available.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:07:15 +0000
Message-ID: <44556.rc207997868@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r207997868
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +              O = "Example Organization";
> +              C = "USA";
> +            };
> +          };
> +        };
> +      }
> +      '';
> +      type = with types; (attrsOf (submodule ({ ... }: {

Can be just
```nix
type = with types; attrsOf (submodule {
```

And therefore remove 2 parens at the end of this section.

And it might work well to use `attrsOf (either path (submodule {` here instead, this would be able to replace `impSpecs` (so this should probably be renamed to just `specs` then).

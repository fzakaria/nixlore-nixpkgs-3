From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Thu, 09 Aug 2018 11:56:13 +0000
Message-ID: <44556.rc208901272@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc207997868@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc207997868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208901272
X-GitHub-Login: srhb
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

While I understand the intention behind combining the specs, I think it'll lead to a poorer understanding of the intended separation. It's important that `impSpec`s are never imported into the store, since they'll most likely (always?) contain secrets. The `either` machinery necessary to facilitate a joined `specs` introduces a lot of opportunities for future maintainers to accidentally import the paths -- and even if it's safe (which it is in the current state) the error messages if you muck up the value are not great.

In contrast, `impSpecs` might look non-dry, but it requires very trivial machinery and it'll be easier to ensure that none of its values are accidentally leaked into the store.

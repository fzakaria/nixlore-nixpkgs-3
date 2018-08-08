From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Wed, 08 Aug 2018 12:11:45 +0000
Message-ID: <44556.rc208556174@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208324202@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208324202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208556174
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,200 @@
> [...]
> +              C = "USA";
> +            };
> +          };
> +        };
> +        otherCert = "/var/certmgr/specs/other-cert.json";
> +      }
> +      '';
> +      type = with types; attrsOf (either (submodule ({ ... }: {

Should the check for `path` really be `(builtins.tryEval (builtins.substring 0 1 (toString x) == "/")).value`? It feels icky to use `tryEval` here, but I certainly do expect `either` to not care about the order of its arguments, and `path` does break this as described.

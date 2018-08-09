From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Thu, 09 Aug 2018 12:00:15 +0000
Message-ID: <44556.rc208902322@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208324202@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208324202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208902322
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

Disregard my comment here, it was pointed out to me that it's complete nonsense, since string coercion errors aren't catchable with tryEval.

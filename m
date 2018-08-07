From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 17:47:51 +0000
Message-ID: <44556.rc208324202@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208324202
X-GitHub-Login: infinisil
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

The `{ ... }:` here is still unnecessary, can drop another pair of `()` then.

Is there a problem with having the `path` type in front of the submodule as originally recommended? I'd rather not go scrolling down many lines to find the other part of the `either`. So I suggest using `either path (submodule { ...` as previously mentioned.

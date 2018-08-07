From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 20:24:26 +0000
Message-ID: <44556.rc208372883@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208324202@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208324202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208372883
X-GitHub-Login: johanot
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

Will remove the `{ ... }:`, no worries :)

I'm so happy you ask about the order of the types, because _yes_ there is a problem actually. IMO it's a bug in the module system. You see, the type check for `types.path` is defined as `builtins.substring 0 1 (toString x) == "/";` . This means that if `x` is of type attrs, then `(toString x)` will fail with `cannot coerce set to string`.

`types.either` is defined as `t1.check || t2.check`. This means that if the submodule is `t1`, then the `t1` type check will guard the failing path check, which thus will never be executed for sets. If, on the other hand, the submodule becomes `t2` in the either-clause, then the path type-check will fail.

I think this should be reported as a bug. The path type-check should somehow check if the input is coercible to a string (and if not return false) before treating it as a string.

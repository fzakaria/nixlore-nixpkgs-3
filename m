From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sat, 16 Dec 2017 22:02:55 +0000
Message-ID: <32737.rc157352250@nixpkgs.nixlore.dev>
In-Reply-To: <32737.patch.fcb89df11184@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev> <32737.patch.fcb89df11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#discussion_r157352250
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -0,0 +1,76 @@
> [...]
> +      metalib = callPackage ../development/coq-modules/metalib { };
> +      paco = callPackage ../development/coq-modules/paco {};
> +      QuickChick = callPackage ../development/coq-modules/QuickChick {};
> +      ssreflect = callPackage ../development/coq-modules/ssreflect { };
> +    };
> +
> +  filterCoqPackages = coq:
> +    lib.filterAttrsRecursive

Is `lib.filterAttrs` insufficient?

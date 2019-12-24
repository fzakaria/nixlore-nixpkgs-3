From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Tue, 24 Dec 2019 05:46:34 +0000
Message-ID: <76349.rc361071226@nixpkgs.nixlore.dev>
In-Reply-To: <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.patch.7d67db391991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r361071226
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,46 +281,28 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -          else "${ghcEnv}/lib/${ghcCommand}-${ghc.version}";
> -      });
> +        combinedPackages = pkgs.lib.filter
> +          (input: pkgs.lib.all (p: input.outPath or null != p.outPath) selected);
> +
> +        packageInputs = pkgs.lib.zipAttrsWith
> +          (_: pkgs.lib.concatMap combinedPackages)
> +          (map getBuildInputs selected);

Could you add a comment on `combinedPackages` and `packageInputs` that explains exactly what they contain?

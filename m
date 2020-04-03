From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.idris: Fix build (new GHC 8.8 & old megaparsec 7)
Date: Fri, 03 Apr 2020 21:25:22 +0000
Message-ID: <84131.rc403343858@nixpkgs.nixlore.dev>
In-Reply-To: <84131.rc402678583@nixpkgs.nixlore.dev>
References: <84131@nixpkgs.nixlore.dev> <84131.rc402678583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84131#discussion_r403343858
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -720,9 +720,15 @@ self: super: {
> [...]
> +  idris = generateOptparseApplicativeCompletion "idris" (doJailbreak (dontCheck
> +    (appendPatches
> +      (super.idris.override { megaparsec = self.megaparsec_7_0_5; }) [
> +        (pkgs.fetchpatch {
> +          url = "https://github.com/idris-lang/Idris-dev/pull/4808.diff";
> +          sha256 = "060ib1rczy34ip8xf3bv1pf28655f6s0bvvij19jhh5dpcr0pf71";
> +          excludes = [ ".travis.yml" "Makefile" "appveyor.yml" ];
> +        })

Done.  Thanks!

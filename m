From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris2: init at 0.0.0 (bf5b229)
Date: Thu, 16 Jan 2020 18:09:57 +0000
Message-ID: <76971.rc367571096@nixpkgs.nixlore.dev>
In-Reply-To: <76971.rc363661207@nixpkgs.nixlore.dev>
References: <76971@nixpkgs.nixlore.dev> <76971.rc363661207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76971#discussion_r367571096
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,54 @@
> +# racket is busted: https://github.com/NixOS/nixpkgs/issues/11698
> +
> +{ stdenv, fetchFromGitHub, makeWrapper, runCommand
> +, idris, chez, racket, chickenPkgs
> +}:
> +
> +stdenv.mkDerivation rec {

I wasn't sure how to make this work with build-idris-package.  E.g. idris2 tests are in their own ipkg called from the makefile; buildInputs might be set incorrectly (idris should only be a nativeBuildInput for idris2 I think?); etc.

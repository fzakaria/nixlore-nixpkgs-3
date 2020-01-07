From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris2: init at 0.0.0 (bf5b229)
Date: Tue, 07 Jan 2020 09:33:18 +0000
Message-ID: <76971.rc363661207@nixpkgs.nixlore.dev>
In-Reply-To: <76971.patch.28568f94e446@nixpkgs.nixlore.dev>
References: <76971@nixpkgs.nixlore.dev> <76971.patch.28568f94e446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76971#discussion_r363661207
X-GitHub-Login: tobim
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

Is there a specific reason you did not use the `build-idris-package` function here?

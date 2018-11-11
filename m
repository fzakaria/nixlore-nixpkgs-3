From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Sun, 11 Nov 2018 23:35:39 +0000
Message-ID: <45446.rc232510418@nixpkgs.nixlore.dev>
In-Reply-To: <45446.patch.926bb30c3964@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev> <45446.patch.926bb30c3964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#discussion_r232510418
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, cmake, fetchurl}:
> +stdenv.mkDerivation rec {
> +
> +  version = "180812";
> +  name = "LAStools-${version}";

 * [Don’t use uppercase letters in the name attribute — e.g., "mplayer-1.0rc2" instead of "MPlayer-1.0rc2".](https://nixos.org/nixpkgs/manual/#sec-package-naming)
 * [If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".](https://nixos.org/nixpkgs/manual/#sec-package-naming)

Maybe their history was re-written, but I don't see any commit on 2018-08-12 (the commit is 2018-08-18). Unless I missed a releases page.

(And yes, partly nit picking here!)

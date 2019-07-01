From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Mon, 01 Jul 2019 17:38:19 +0000
Message-ID: <63608.rc299148373@nixpkgs.nixlore.dev>
In-Reply-To: <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev> <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#discussion_r299148373
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, cmake, SDL2, libGLU }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "SDL_gpu";
> +  version = "20190124";

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

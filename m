From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h5utils: init at 1.13.1
Date: Sat, 17 Mar 2018 19:52:53 +0000
Message-ID: <37092.rc175268424@nixpkgs.nixlore.dev>
In-Reply-To: <37092.rc175266849@nixpkgs.nixlore.dev>
References: <37092@nixpkgs.nixlore.dev> <37092.rc175266849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37092#discussion_r175268424
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/h5utils/default.nix b/pkgs/tools/misc/h5utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +let
> +  mpi = hdf5.mpi;
> +  mpiSupport = hdf5.mpiSupport;
> +in stdenv.mkDerivation rec {
> +  version = "1.13";
> +  name = "h5utils-${version}";
> +
> +  src = fetchurl {

As a counterpoint, the package Readme explicitly suggests installing from the tarball, not a git clone:

"(Download this .tar.gz file rather than cloning the git repo unless you are a developer, since the git repo requires additional tools to build as described below.)"

Does that change things?

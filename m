From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Wed, 30 May 2018 15:02:31 +0000
Message-ID: <41259.rc191804072@nixpkgs.nixlore.dev>
In-Reply-To: <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r191804072
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -38,14 +75,33 @@ buildPythonPackage rec {
> [...]
>    installFlags = lib.optional isPy36 "--no-dependencies";
>  
> +  # Note that we need to run *after* the fixup phase because the
> +  # libraries are loaded at runtime. If we run in preFixup then
> +  # patchelf --shrink-rpath will remove the cuda libraries.
> +  postFixup = let
> +    rpath = stdenv.lib.makeLibraryPath
> +      (if cudaSupport then

use lib.optionals for the extra items.

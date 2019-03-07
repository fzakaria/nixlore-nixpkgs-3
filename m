From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Thu, 07 Mar 2019 07:57:11 +0000
Message-ID: <56786.rc263269673@nixpkgs.nixlore.dev>
In-Reply-To: <56786.patch.9732c4422591@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev> <56786.patch.9732c4422591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#discussion_r263269673
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
> @@ -1,12 +1,17 @@
> [...]
>  buildPythonPackage {
>    inherit (dlib) name src nativeBuildInputs buildInputs meta;
>  
> +  # although AVX can be enabled, we never test with it. Some Hydra machines
> +  # fail because of this, however their build results are probably used on hardware
> +  # with AVX support.
>    checkPhase = ''
>      ${python.interpreter} nix_run_setup test --no USE_AVX_INSTRUCTIONS

This should follow how it is built.

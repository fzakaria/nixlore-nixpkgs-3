From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sat, 09 Mar 2019 17:56:43 +0000
Message-ID: <56786.rc264008276@nixpkgs.nixlore.dev>
In-Reply-To: <56786.rc263269673@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev> <56786.rc263269673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#discussion_r264008276
X-GitHub-Login: Ma27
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

full ack then. I'll resolve this discussion for now and subscribe myself to the discourse thread. As soon as we have a solution for this in nixpkgs, I can improve the `dlib` package. For now I'd like to see this merged and backported into the release.

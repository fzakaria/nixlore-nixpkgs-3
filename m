From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Thu, 15 Jun 2017 15:14:25 +0000
Message-ID: <26580.rc122229562@nixpkgs.nixlore.dev>
In-Reply-To: <26580.rc122073265@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.rc122073265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122229562
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  doCheck = false;
> +
> +  patches = [ ./compiler.patch ];
> +  postPatch =
> +    let
> +      # Closure for running a command in a stdenv for building with given buildInputs
> +      wrapped = command: buildInputs:

Perhaps this sort of function could be added the standard libraries?

I say that as I think there are actually quite a few places it could be used.  For example, I recently packaged up [COFFEE](https://github.com/coneoproject/COFFEE) which has similar issues (another python package that compiles code on the fly and then dynamically loads it into itself).

I also noticed in another package that behind the scenes nvcc was being called and it was using my system gcc.  This was failing as nvcc wasn't compatible with the system gcc version.  Ideally a Nix provided nvcc should be using a Nix provided gcc determined at the installation time of the nvcc.

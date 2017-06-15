From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Thu, 15 Jun 2017 15:09:58 +0000
Message-ID: <26580.rc122228319@nixpkgs.nixlore.dev>
In-Reply-To: <26580.rc122073265@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.rc122073265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122228319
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

The issue I ran into is that Theano tries to compile the code it generates with just a standard g++ call, and then expects to be able to dynamically load the results into itself.  Generally this goes wrong because

1. the system g++ cannot find the required libraries or, even if the first succeeds,

2. the resulting binary is not compatible with running Theano (i.e., depends on the system versions of common libraries like glibc which, especially if you are not using NixOS, may not match the ones Theano was compiled with).

Ideally I think you would want the runtime builds to execute in the same sort of environment that build-time builds were done in.  Hence the above code to capture an appropriate stdenv.  I [emailed the nix-dev mailing list](https://mailman.science.uu.nl/pipermail/nix-dev/2017-June/023893.html) about this earlier, but haven't received any replies.

It would be possible to further patch Theano or use `makeWrapper`/`wrapProgram` to add the appropriate compiler flags so it can find its libraries.  I think the above may be more elegant and less maintenance though as you automatically get the full build environment (i.e., the closure of the required includes, the setting of the appropriate NIX_* flags to enforce compiler purity, etc.).

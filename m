From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:49:25 +0000
Message-ID: <26007.rc117887487@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc117883964@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc117883964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117887487
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -10,6 +10,10 @@
>  , zlib ? null, extraPackages ? [], extraBuildCommands ? ""
>  , dyld ? null # TODO: should this be a setup-hook on dyld?
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
> +, # Prefix for binaries. Customarily ends with a dash separator.
> +  prefix ? stdenv.lib.optionalString (targetPlatform != hostPlatform)
> +                                     (targetPlatform.config + "-")

It used to not be a parameter, but I figured technically prefixing is a matter of taste, and users might want things to not be prefixed.

But it probably is a bad idea is the underlying compiler will already be prefixed or not, and as you noticed the llvm stuff isn't prefixed so it's conditional too.

So either I can just let-bind it, or I'll have a separate "in prefix" and "out prefix", and define is prefix to be non-`""` only when cross compiling *and* using GCC. Your call :).

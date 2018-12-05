From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Wed, 05 Dec 2018 21:02:24 +0000
Message-ID: <51588.rc239235954@nixpkgs.nixlore.dev>
In-Reply-To: <51588@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#discussion_r239235954
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -89,7 +89,13 @@ with pkgs;
> [...]
>  
> -  autoPatchelfHook = makeSetupHook { name = "auto-patchelf-hook"; }
> +  autoPatchelfHook = makeSetupHook {
> +    name = "auto-patchelf-hook";
> +    substitutions = rec {
> +      ld = "${stdenv.cc}/nix-support/dynamic-linker";
> +      ld32 = if stdenv.hostPlatform.is32bit then ld
> +        else "${stdenv_32bit.cc}/nix-support/dynamic-linker-m32";

A shortcut in `stdenv.cc.bintools` (like the existing `dynamicLinker`) would remove the reliance on this output, as it's probably only supported for GCC libc.

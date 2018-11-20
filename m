From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Tue, 20 Nov 2018 19:02:08 +0000
Message-ID: <50562.rc235130436@nixpkgs.nixlore.dev>
In-Reply-To: <50562.rc234462838@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev> <50562.rc234462838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#discussion_r235130436
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -8,6 +8,10 @@ let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis
>  
>  rec {
>    patterns = rec {
> +    # NOTE: normal stuff should use i686, this type is purely for
> +    # "i386-pc-elf" target (e.g. coreboot and its payloads)
> +    isi386         = { cpu = cpuTypes.i386; };
> +
>      isi686         = { cpu = cpuTypes.i686; };

LLVM does http://llvm.org/doxygen/Triple_8cpp_source.html has `i386` through `i986`, fwiw.

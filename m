From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Mon, 19 Nov 2018 01:35:18 +0000
Message-ID: <50562.rc234475111@nixpkgs.nixlore.dev>
In-Reply-To: <50562.rc234462838@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev> <50562.rc234462838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#discussion_r234475111
X-GitHub-Login: matthewbauer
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

That sounds good! If anything truly works on just i686 then just ask users to do ```stdenv.hostPlatform.parsed.cpu.name == "i686"```.

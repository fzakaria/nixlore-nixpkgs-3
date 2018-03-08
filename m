From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: fixes
Date: Thu, 08 Mar 2018 23:33:55 +0000
Message-ID: <36581.rc173326026@nixpkgs.nixlore.dev>
In-Reply-To: <36581.rc173324782@nixpkgs.nixlore.dev>
References: <36581@nixpkgs.nixlore.dev> <36581.rc173324782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36581#discussion_r173326026
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12273,7 +12273,9 @@ with pkgs;
>    knot-dns = callPackage ../servers/dns/knot-dns { };
>    knot-resolver = callPackage ../servers/dns/knot-resolver {
>      # TODO: vimNox after it gets fixed on Darwin or something lighter
> -    hexdump = if stdenv.isLinux then utillinux.bin else vim/*xxd*/;
> +    hexdump = if stdenv.isLinux then utillinux.bin

:+1: for this. I believe it would work fine to just move this to top-level.

Oddly enough "vim" doesn't actually provide hexdump anymore (did it ever?). We do have an "xxd" derivation as well.

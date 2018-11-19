From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: support i386-pc-elf target, make errors prettier
Date: Mon, 19 Nov 2018 18:35:37 +0000
Message-ID: <50562.rc234733270@nixpkgs.nixlore.dev>
In-Reply-To: <50562.patch.c66dd65845d5@nixpkgs.nixlore.dev>
References: <50562@nixpkgs.nixlore.dev> <50562.patch.c66dd65845d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50562#discussion_r234733270
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -82,6 +82,7 @@ rec {
>      aarch64  = { bits = 64; significantByte = littleEndian; family = "arm"; version = "8"; };
>      aarch64_be = { bits = 64; significantByte = bigEndian; family = "arm"; version = "8"; };
>  
> +    i386     = { bits = 32; significantByte = littleEndian; family = "x86"; }; # see inspect.nix

We can use `version` like arm.

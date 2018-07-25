From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 19:21:34 +0000
Message-ID: <44092.rc205232612@nixpkgs.nixlore.dev>
In-Reply-To: <44092.rc205143614@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.rc205143614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205232612
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -89,7 +89,7 @@ rec {
>      mips64el = { bits = 64; significantByte = littleEndian; family = "mips"; };
>  
>      powerpc  = { bits = 32; significantByte = bigEndian;    family = "power"; };
> -
> +    powerpc64le  = { bits = 64; significantByte = littleEndian;    family = "power"; };

No
- powerpc64 is a different architecture ( POWER <= 7 ) that I do not own any hardware for, and will very likely disappear in future.
- powerpcle does not exist I think.

powerpc64le is the usual code name used by distribution for OpenPOWER power8/9 generation. meaning PowerPC architecture, 64 bits, little endian.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 22:51:34 +0000
Message-ID: <30484.rc150355231@nixpkgs.nixlore.dev>
In-Reply-To: <30484.rc150350044@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.rc150350044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r150355231
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/binutils-opcodes/default.nix b/pkgs/development/libraries/binutils-opcodes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # We just want to build binutils-opcodes
> +  postPatch = ''
> +    cd opcodes
> +    find . ../include/opcode -type f -exec sed {} -i -e 's/"bfd.h"/<bfd.h>/' \;
> +  '';
> +
> +  nativeBuildInputs = [ autoreconfHook264 bison buildPackages.stdenv.cc ];

Nah that would be `stdenv.cc` (or `pkgs.stdenv.cc`). This is for building the codegen tools.

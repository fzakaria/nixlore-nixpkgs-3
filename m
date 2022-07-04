From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.5.23 -> 2.20.2
Date: Mon, 04 Jul 2022 01:41:01 +0000
Message-ID: <78613.rc912571372@nixpkgs.nixlore.dev>
In-Reply-To: <78613.patch.a6ccae1135da@nixpkgs.nixlore.dev>
References: <78613@nixpkgs.nixlore.dev> <78613.patch.a6ccae1135da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78613#discussion_r912571372
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -50,50 +55,20 @@ let
> [...]
> 
> -    postPatch = ''
> -      # fix build with llvm 5.0.2 by adding it to the list of known versions
> -      # TODO: check if still needed on next update
> -      substituteInPlace compiler/Makefile.unix \
> -        --replace "5.0.0 5.0.1" "5.0.0 5.0.1 5.0.2"
> +    cmakeFlags = ''
> +      -C ../backends/all.cmake -C  ../targets/all.cmake ..

were the trailing `..` added on purpose?

https://github.com/NixOS/nixpkgs/pull/180067

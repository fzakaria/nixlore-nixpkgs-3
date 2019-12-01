From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size, more robust runtime
Date: Sun, 01 Dec 2019 02:41:00 +0000
Message-ID: <74682.rc352315914@nixpkgs.nixlore.dev>
In-Reply-To: <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
References: <74682@nixpkgs.nixlore.dev> <74682.patch.aa2c03f1cefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74682#discussion_r352315914
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -91,20 +92,25 @@ let
> [...]
>        install -Dm755 .build/crystal $out/bin/crystal
>        wrapProgram $out/bin/crystal \
> -          --suffix PATH : ${lib.makeBinPath [ clang which ]} \
> +          --suffix PATH : ${lib.makeBinPath [ pkgconfig clang which ]} \
>            --suffix CRYSTAL_PATH : lib:$out/lib/crystal \
> -          --suffix LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
> +          --suffix CRYSTAL_LIBRARY_PATH : ${
> +            lib.makeLibraryPath (commonBuildInputs extraBuildInputs)

commonBuildInputs already contains extraBuildInputs.

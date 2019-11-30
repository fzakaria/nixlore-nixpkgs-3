From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size, more robust runtime
Date: Sat, 30 Nov 2019 11:31:40 +0000
Message-ID: <74682.rc352280429@nixpkgs.nixlore.dev>
In-Reply-To: <74682.rc352259708@nixpkgs.nixlore.dev>
References: <74682@nixpkgs.nixlore.dev> <74682.rc352259708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74682#discussion_r352280429
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -95,16 +96,27 @@ let
> [...]
>  
>        install -Dm755 .build/crystal $out/bin/crystal
>        wrapProgram $out/bin/crystal \
> -          --suffix PATH : ${lib.makeBinPath [ clang which ]} \
> +          --suffix PATH : ${lib.makeBinPath [ pkgconfig clang which ]} \
>            --suffix CRYSTAL_PATH : lib:$out/lib/crystal \
> -          --suffix LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
> +          --suffix CRYSTAL_LIBRARY_PATH : ${lib.makeLibraryPath (compiler.buildInputs ++ [

Ah, I didn't know about this. I tried the `make*Path` functions, but none really fit well.

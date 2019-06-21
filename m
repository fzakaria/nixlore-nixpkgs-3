From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 0.19.4 -> 0.20.0
Date: Fri, 21 Jun 2019 03:15:04 +0000
Message-ID: <62845.rc296082677@nixpkgs.nixlore.dev>
In-Reply-To: <62845.rc296082488@nixpkgs.nixlore.dev>
References: <62845@nixpkgs.nixlore.dev> <62845.rc296082488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62845#discussion_r296082677
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -48,35 +47,53 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  installPhase = ''
> -    install -Dt $out/bin bin/* koch
> -    ./koch install $out
> -    mv $out/nim/bin/* $out/bin/ && rmdir $out/nim/bin
> -    mv $out/nim/*     $out/     && rmdir $out/nim
> -    wrapProgram $out/bin/nim \
> -      --suffix PATH : ${lib.makeBinPath [ stdenv.cc ]}

Does "nim compile" work for you in pure environment?

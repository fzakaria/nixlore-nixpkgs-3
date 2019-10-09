From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: use cmake for building.
Date: Wed, 09 Oct 2019 20:12:55 +0000
Message-ID: <70851.rc333210406@nixpkgs.nixlore.dev>
In-Reply-To: <70851.rc333208767@nixpkgs.nixlore.dev>
References: <70851@nixpkgs.nixlore.dev> <70851.rc333208767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70851#discussion_r333210406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -42,25 +40,26 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp ispc $out/bin
> +    cp bin/ispc $out/bin

actually, the default cmake phase makes this irrelevant. just remove the installPhase altogether

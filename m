From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Mon, 26 Feb 2018 17:02:31 +0000
Message-ID: <35520.rc170663003@nixpkgs.nixlore.dev>
In-Reply-To: <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170663003
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -19,10 +21,19 @@ stdenv.mkDerivation rec {
>    # The build enables -O2 by default for everything else.
>    hardeningDisable = stdenv.lib.optional stdenv.cc.isClang "fortify";
>  
> +  depsBuildBuild = stdenv.lib.optional stdenv.isCross buildPackages.stdenv.cc;

Lets make this unconditional? It won't hurt for native builds, but conversely every cross-only conditional is an invitation for bit-rot. Totally understand landing as is first, and then sending in the unconditional version as a staging PR after if its a mass-rebuild. [Sometimes my rebuild avoidance is just impatience to get something else working :).]

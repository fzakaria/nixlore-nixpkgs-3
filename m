From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuapl: add Darwin support
Date: Sun, 18 Dec 2016 12:08:33 +0000
Message-ID: <21251.rc92939966@nixpkgs.nixlore.dev>
In-Reply-To: <21251.rc92939588@nixpkgs.nixlore.dev>
References: <21251@nixpkgs.nixlore.dev> <21251.rc92939588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21251#discussion_r92939966
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnu-apl/default.nix b/pkgs/development/interpreters/gnu-apl/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ readline gettext ncurses ];
>  
> +  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''
> +    sed -i "s@malloc.h@malloc/malloc.h@" src/LApack.cc

Done!

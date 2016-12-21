From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: init at 0.20.3
Date: Wed, 21 Dec 2016 16:56:42 +0000
Message-ID: <21339.rc93476930@nixpkgs.nixlore.dev>
In-Reply-To: <21339.patch.790818540081@nixpkgs.nixlore.dev>
References: <21339@nixpkgs.nixlore.dev> <21339.patch.790818540081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21339#discussion_r93476930
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +      crystal-${version}-1/embedded/bin/crystal
> +  '';
> +
> +  buildPhase = ''
> +    ${fixPrebuiltBinary}
> +
> +    cd crystal-${version}
> +    make PATH="../crystal-${version}-1/bin:$PATH"

You are the expert here but perhaps it is better build the compiler in release mode with release=1. 
https://github.com/crystal-lang/crystal/blob/master/Makefile

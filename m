From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune: 2.6.2 -> 2.10.0, use official tarball
Date: Tue, 03 Sep 2019 16:22:49 +0000
Message-ID: <67280.rc320362880@nixpkgs.nixlore.dev>
In-Reply-To: <67280.patch.f0485a852418@nixpkgs.nixlore.dev>
References: <67280@nixpkgs.nixlore.dev> <67280.patch.f0485a852418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67280#discussion_r320362880
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,37 +1,38 @@
> [...]
> -    rm -r $out/games
> -  '';
> +  cmakeFlags = [
> +    "-DLOCALDIR=${placeholder "out"}/share/fortunes"
> +  ];
> +
> +  patches = [ (builtins.toFile "not-a-game.patch" ''
> +    diff --git a/CMakeLists.txt b/CMakeLists.txt

This is a pretty interesting way to produce a patch.

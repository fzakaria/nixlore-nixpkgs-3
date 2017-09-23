From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc prebuilt: Add 7.8.4, 7.10.3 and 8.2.1, and make consistent style
Date: Sat, 23 Sep 2017 14:10:27 +0000
Message-ID: <29688.rc140634309@nixpkgs.nixlore.dev>
In-Reply-To: <29688.patch.660073e9b7d1@nixpkgs.nixlore.dev>
References: <29688@nixpkgs.nixlore.dev> <29688.patch.660073e9b7d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29688#discussion_r140634309
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/6.10.2-binary.nix b/pkgs/development/compilers/ghc/6.10.2-binary.nix
> @@ -58,44 +66,31 @@ stdenv.mkDerivation rec {
> [...]
> -          module Main where
> -          main = putStrLn "yes"
> -        EOF
> -        $out/bin/ghc --make main.hs
> -        echo compilation ok
> -        [ $(./main) == "yes" ]
> -      '';
> +  dostallCheck = true;

Typo.

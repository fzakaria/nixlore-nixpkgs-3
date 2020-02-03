From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: fix install on macOS
Date: Mon, 03 Feb 2020 02:38:34 +0000
Message-ID: <79067.rc373902709@nixpkgs.nixlore.dev>
In-Reply-To: <79067.rc373834087@nixpkgs.nixlore.dev>
References: <79067@nixpkgs.nixlore.dev> <79067.rc373834087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79067#discussion_r373902709
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -10,8 +10,15 @@ mkDerivation rec {
>      sha256 = "0i2385hamhd9i7jdy906cfrd81cybw524j92l87c8pzrkxphignk";
>      fetchSubmodules = true;
>    };
> -  nativeBuildInputs = [ qmake pkgconfig ];
> +  nativeBuildInputs = [ qmake pkgconfig wrapQtAppsHook ];

It's not implied, the deriver adds the dependency by design, and in 19.09 we had fix several 100+ expressions to use `mkDerivation` instead of `stdenv.mkDerivation` because people didn't read the docs.
It was even requested in the PR that initially was meant fix this https://github.com/NixOS/nixpkgs/pull/78296 https://github.com/NixOS/nixpkgs/compare/c2ce79000873d1936c07ec0261c200927c2bb40c..717c2207c2a0fe702ff678af230e583e05deb177

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] More closure size improvements for NixOS 19.09
Date: Sun, 29 Sep 2019 21:44:34 +0000
Message-ID: <70025.rc329372429@nixpkgs.nixlore.dev>
In-Reply-To: <70025.patch.92a51ddc8fd2@nixpkgs.nixlore.dev>
References: <70025@nixpkgs.nixlore.dev> <70025.patch.92a51ddc8fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70025#discussion_r329372429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -17,6 +17,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0hlxakpyjg4q9hp7yp3har1n78341b4knwyll28hn48vykg28pza";
>    };
>  
> +  outputs = [ "out" "dev" ];

we actually already went a lot further with this
* https://github.com/NixOS/nixpkgs/commit/e1cb839d17d7ec6bdf97624e0f1c0f0af6fb62c3#diff-b15562677b44058bddf61ce5bc1b5c20

There's other commits there that clean up dependencies etc. on master that perhaps we can backport.

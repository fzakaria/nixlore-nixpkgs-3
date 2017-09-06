From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 03:29:57 +0000
Message-ID: <29028.rc137164251@nixpkgs.nixlore.dev>
In-Reply-To: <29028.rc137151711@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.rc137151711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137164251
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
> @@ -11,9 +11,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ pkgconfig ncurses boehmgc ];
>    nativeBuildInputs = [ help2man perl ];
>  
> -  # `help2man' wants to run Zile, which fails when cross-compiling.
> -  crossAttrs.nativeBuildInputs = [];

Cross unfortunately fairly broken until https://github.com/NixOS/nixpkgs/pull/26805 or similar lands. My intent--which I failed at here--was to clean these things up without changing their behavior so I can more easily fix them later.

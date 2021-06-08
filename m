From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent-ps, libtorrent-ps: init at 1.1-37c9d4b
Date: Tue, 08 Jun 2021 15:25:53 +0000
Message-ID: <60982.rc647553402@nixpkgs.nixlore.dev>
In-Reply-To: <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
References: <60982@nixpkgs.nixlore.dev> <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60982#discussion_r647553402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
> @@ -15,10 +15,8 @@ stdenv.mkDerivation rec {
>      sha256 = "027qanwcisxhx0bq8dn8cpg8563q0k2pm8ls278f04n7jqvvwkp0";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libtool autoconf automake cppunit openssl libsigcxx zlib ];
> -
> -  preConfigure = "./autogen.sh";
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```

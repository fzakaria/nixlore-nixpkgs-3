From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libbitcoin: 2.11.0 -> 3.4.0
Date: Wed, 20 Dec 2017 23:06:44 +0000
Message-ID: <32904.rc158159563@nixpkgs.nixlore.dev>
In-Reply-To: <32904.rc158107676@nixpkgs.nixlore.dev>
References: <32904@nixpkgs.nixlore.dev> <32904.rc158107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32904#discussion_r158159563
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin.nix b/pkgs/tools/misc/libbitcoin/libbitcoin.nix
> @@ -34,8 +34,6 @@ in stdenv.mkDerivation {
>      platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ chris-martin ];
>  
> -    # https://wiki.unsystem.net/en/index.php/Libbitcoin/License
> -    # AGPL with an additional clause
>      license = licenses.agpl3;

Meaning, you can link it dynamically without disclosing your source code or licensing under the same license, but if you link it in statically, you should use the same license (AGPL with lesser clause).

If it were licensed under GPL you could make private changes and as long as you don't distribute them in any form (source or binary) you could just not give them back. AGPL makes network use equivalent to redistribution, i.e. any software under this license should be licensed under the same license to all users that interface with this library on any network.

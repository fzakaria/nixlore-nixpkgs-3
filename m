From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Thu, 26 Sep 2019 11:00:50 +0000
Message-ID: <16600.rc328559279@nixpkgs.nixlore.dev>
In-Reply-To: <16600.rc328526443@nixpkgs.nixlore.dev>
References: <16600@nixpkgs.nixlore.dev> <16600.rc328526443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600#discussion_r328559279
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjson-rpc-cpp/default.nix b/pkgs/development/libraries/libjson-rpc-cpp/default.nix
> @@ -1,30 +1,69 @@
> [...]
> +      q="$p:${stdenv.lib.makeLibraryPath [ stdenv.cc.cc jsoncpp argtable libmicrohttpd curl ]}:$out/lib"
> +      patchelf --set-rpath $q $1
> +    }
> +
> +    make install
>  
> -  buildInputs = [ cmake curl ];
> +    sed -i -re "s#-([LI]).*/Build/Install(.*)#-\1$out\2#g" Install/lib/pkgconfig/*.pc

I've removed that line and added 
```
-DUNIX_DOMAIN_SOCKET_SERVER=YES \
-DUNIX_DOMAIN_SOCKET_CLIENT=YES
```

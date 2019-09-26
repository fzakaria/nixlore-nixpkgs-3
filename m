From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Thu, 26 Sep 2019 09:37:30 +0000
Message-ID: <16600.rc328526443@nixpkgs.nixlore.dev>
In-Reply-To: <16600.patch.83fd63995af5@nixpkgs.nixlore.dev>
References: <16600@nixpkgs.nixlore.dev> <16600.patch.83fd63995af5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600#discussion_r328526443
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

Hey @artuuge! I want to update the `libjson-rpc-cpp` to `1.2.0`, I've started with this http://ix.io/1X0R (added `redis`, `hiredis` and `catch2` deps), but I'm not sure what else needs to be changed... I know very little about CMake and I've never packaged a C++ library before, so I don't have any idea about what that `sed -i -re "s#-([LI]).*/Build/Install(.*)#-\1$out\2#g" Install/lib/pkgconfig/*.pc` means, for example. I'd appreciate any suggestions/comments :pray:

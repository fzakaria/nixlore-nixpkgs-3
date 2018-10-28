From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtest: Add pkgconfig support
Date: Sun, 28 Oct 2018 09:25:18 +0000
Message-ID: <49310.rc228740867@nixpkgs.nixlore.dev>
In-Reply-To: <49310.patch.d89ed3b5a02d@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev> <49310.patch.d89ed3b5a02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310#discussion_r228740867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtest/default.nix b/pkgs/development/libraries/gtest/default.nix
> @@ -10,24 +10,7 @@ stdenv.mkDerivation rec {
> [...]
> -    ln -s $out/lib/libgmock.a $out/lib/libgoogletest.a
> -    mkdir -p $out/include
> -    cp -v -r ../googlemock/include/gmock $out/include
> -    cp -v -r ../googletest/include/gtest $out/include
> -    mkdir -p $out/src
> -    cp -v -r ../googlemock/src/* ../googletest/src/* $out/src
> -  '';
> +  buildInputs = [ cmake ninja ];

Should be the following to make cross-compilation work:

```suggestion
  nativeBuildInputs = [ cmake ninja ];
```

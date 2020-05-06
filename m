From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: include header files
Date: Wed, 06 May 2020 21:47:59 +0000
Message-ID: <87141.rc421112359@nixpkgs.nixlore.dev>
In-Reply-To: <87141.patch.436c1540bd97@nixpkgs.nixlore.dev>
References: <87141@nixpkgs.nixlore.dev> <87141.patch.436c1540bd97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87141#discussion_r421112359
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wabt/default.nix b/pkgs/development/tools/wabt/default.nix
> @@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [ "-DBUILD_TESTS=OFF" "-DCMAKE_PROJECT_VERSION=${version}" ];
>    buildInputs = [ python3 ];
>  
> +  postInstall = ''
> +    mkdir -p $out/include
> +    cp $src/wasm2c/*.{c,h} $out/include

Where should C source files go?

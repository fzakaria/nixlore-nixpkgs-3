From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: 0.15.1 -> 0.16.0
Date: Wed, 26 Feb 2020 08:15:34 +0000
Message-ID: <79817.rc384329908@nixpkgs.nixlore.dev>
In-Reply-To: <79817.patch.56c2b7cb9a97@nixpkgs.nixlore.dev>
References: <79817@nixpkgs.nixlore.dev> <79817.patch.56c2b7cb9a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79817#discussion_r384329908
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -40,6 +40,15 @@ in stdenv.mkDerivation rec {
>      ./jemalloc-disable-shared.patch
>    ];
> 
> +  # Adjust CMake target names to make -DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON work.
> +  # Remove this when updating to the next version.
> +  postPatch = ''
> +    patch -p2 < ${(fetchpatch {

Just use
```
    (fetchpatch {
      url = "https://github.com/apache/arrow/commit/396861b38d2f4e805db7c2ecd2c96fff0ca2678b.patch";
      sha256 = "0ki7nx858374anvwyi4szz5hgnnzv4fghdd05c38bzry9rfljgb1";
      stripLen = 1;
    })
```

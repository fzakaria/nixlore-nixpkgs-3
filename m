From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Mon, 19 Feb 2018 10:50:15 +0000
Message-ID: <34893.rc169041084@nixpkgs.nixlore.dev>
In-Reply-To: <34893.rc168963235@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev> <34893.rc168963235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#discussion_r169041084
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -232,23 +244,21 @@ stdenv.mkDerivation rec {
>      # https://bugs.swift.org/browse/SR-4633
>      patch -p1 -d swift -i ${./patches/icu59.patch}
>  
> +    # https://bugs.swift.org/browse/SR-5779
> +    sed -i -e 's|"-latomic"|"-Wl,-rpath,${clang.cc.gcc.lib}/lib" "-L${clang.cc.gcc.lib}/lib" "-latomic"|' swift/cmake/modules/AddSwift.cmake

`libatomic.so` is required for `__atomic_load` and other `__atomic_*` functions. If `libc++` provides them, we may eliminate dependency to GCC apckage.

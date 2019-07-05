From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 19:17:24 +0000
Message-ID: <64319.rc300777555@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300777555
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildPhase = ''
> +    mkdir -p $out
> +    mkdir build
> +    cd build
> +    cmake -DCMAKE_INSTALL_PREFIX=$out -DLLVM_ENABLE_FFI=ON -DLLVM_ENABLE_RTTI=ON -DLLVM_INSTALL_UTILS=ON -DCMAKE_BUILD_TYPE=Release ../llvm
> +    cmake --build .
> +    cmake --build . --target install

This seemingly implements a standard cmake workflow:
```
mkdir build; cd build
cmake ..
make
make install
```
Why not let `cmake` setup hook do the work for us?

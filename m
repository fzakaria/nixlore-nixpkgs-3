From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: fix msgpack dependency, disable failing test, Darwin
Date: Sun, 19 Aug 2018 17:56:14 +0000
Message-ID: <45342.c414144181@nixpkgs.nixlore.dev>
In-Reply-To: <45342@nixpkgs.nixlore.dev>
References: <45342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45342#issuecomment-414144181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45342&attempt_id=5028c7f5-b5ad-4779-8d45-c21d458b5d24)

Attempted: neovim-qt

Partial log (click to expand)
```
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:379: src/nvim/auto/ex_cmds.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/fw0z0jpsm07y6rvgralcd6hi4p90pisa-neovim-unwrapped-0.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/2b3vl1y8w0di94ykvnhp9agl4x4ls5hw-neovim-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5n5649ffaiz5brfbna9l1q3j53l2ddyn-neovim-qt-0.2.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5n5649ffaiz5brfbna9l1q3j53l2ddyn-neovim-qt-0.2.8.drv' failed
```

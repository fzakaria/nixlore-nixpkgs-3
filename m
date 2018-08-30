From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 30 Aug 2018 07:35:30 +0000
Message-ID: <43388.c417220022@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-417220022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43388&attempt_id=9c658e6d-7574-43e5-b805-5f1b3cb5d749)

Attempted: vimPlugins.ensime-vim, neovim-qt

Partial log (click to expand)
```
        [C]: in function 'match'
        /build/source/src/nvim/generators/gen_declarations.lua:255: in main chunk
        [C]: at 0x00405660
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:379: src/nvim/auto/ex_cmds.c.generated.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2865: src/nvim/CMakeFiles/nvim.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/8wlprfis36fzvqd5a8shbxi0rp6qrshv-neovim-unwrapped-0.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/a1b5hvm78zx5d1k5vcnkv3dq6cxihc1x-neovim-0.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4292n7x7fwqgp2g0qhx9pav86wjd30av-neovim-qt-0.2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4292n7x7fwqgp2g0qhx9pav86wjd30av-neovim-qt-0.2.9.drv' failed
```

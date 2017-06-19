From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building python3Packages.protobuf3_2 on OS X fails due to string include
Date: Mon, 19 Jun 2017 10:58:34 +0000
Message-ID: <26531.c309407145@nixpkgs.nixlore.dev>
In-Reply-To: <26531@nixpkgs.nixlore.dev>
References: <26531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26531#issuecomment-309407145
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem does not seem all-too widespread, but there are a few instances:

[Search results for: `"${libcxx}/include/c++/v1"`](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=%22%24%7Blibcxx%7D%2Finclude%2Fc%2B%2B%2Fv1%22&type=)

### python
[numba](https://github.com/NixOS/nixpkgs/blob/6b999f3c42607342231b6fe119fcf0f934f40fd8/pkgs/development/python-modules/numba/default.nix#L26)
[matplotlib](https://github.com/NixOS/nixpkgs/blob/6b999f3c42607342231b6fe119fcf0f934f40fd8/pkgs/development/python-modules/matplotlib/default.nix#L32)
[pandas](https://github.com/NixOS/nixpkgs/blob/76e082922f34ba9915d53492b1a4075e51fd2915/pkgs/development/python-modules/pandas/default.nix#L60)
### haskell
[llvm-general](https://github.com/NixOS/nixpkgs/blob/c976806322f322413f3df704d26c32b3f6921642/pkgs/development/haskell-modules/configuration-nix.nix#L233)
### R
[R](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/r-modules/generic-builder.nix#L11)

### other
[qt-4.8](https://github.com/NixOS/nixpkgs/blob/63150762bafc0423761844d203efa67954824286/pkgs/development/libraries/qt-4.x/4.8/default.nix#L167)
[juicipp](https://github.com/NixOS/nixpkgs/blob/73a21ae6c93f1d37d68e21c31768f4df6e92e403/pkgs/applications/editors/jucipp/default.nix#L56)
[cctools](https://github.com/NixOS/nixpkgs/blob/0d88299019bcd0611ec7356e7e380d9706f09f9d/pkgs/os-specific/darwin/cctools/port.nix#L75)
[xcode](https://github.com/NixOS/nixpkgs/blob/f6a7296499cb397651f3ec8d7244330db88980d7/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix#L41)
[irods](https://github.com/NixOS/nixpkgs/blob/3c320fe7b1039a5d4bfc067b81e4028876c40af5/pkgs/tools/filesystems/irods/common.nix#L26)
[maloader](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/os-specific/darwin/maloader/default.nix#L19)

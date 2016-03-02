From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: requireFile and nix-prefetch-url disagree on where a file should be in the nix store
Date: Wed, 02 Mar 2016 20:04:35 +0000
Message-ID: <13624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13624
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux laplace 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
- System: 15.09.git.9220f03 (Dingo)
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: "15.09.git.9220f03"
## Describe your issue here

The package `ios-cross-compile` does not build on my machine. I have been trying to improve it so that it does. It requires the iOS SDK that is packaged with Xcode which Apple prohibits from being redistributed. So, a user that wants to install ios-cross-compile must acquire and store the SDK themself. this is what i'm trying to do.

> ➜  ~  XDG_RUNTIME_DIR=/tmp nix-prefetch-url file:///home/danharaj/Xcode_7.2.dmg
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> ...
> warning: dumping very large path (> 256 MiB); this may run out of memory
> path is ‘/nix/store/pfglxcllqbhvc7p81di46fhxm277z7yn-Xcode_7.2.dmg’
> 1j12faz6gx0csnhzg5vjny9bl16vby76dqbxhpll748mzfmxs23g

this is my test expression:
```
{ nixpkgs ? import <nixpkgs> {} }:

let inherit (nixpkgs) stdenv requireFile;
in requireFile {
     name = "Xcode_7.2.dmg";
     sha256 = "1j12faz6gx0csnhzg5vjny9bl16vby76dqbxhpll748mzfmxs23g";
     message = ''
       Xcode not found.
       1. acquire Xcode_7.2.dmg from Apple
       2. in a shell, execute:
         XDG_RUNTIME_DIR=/tmp nix-prefetch-url file:///path/to/Xcode_7.2.dmg
     '';
}
```
### Expected result

This expression should succeed. The file name and the hash name both agree with the result of nix-prefetch-url.
### Actual result

The expression fails to build:

> ➜  ~  nix-build default.nix
> these derivations will be built:
>   /nix/store/0n3b724i2n28qz9cls0fcymjmsvgalfl-Xcode_7.2.dmg.drv
> building path(s) ‘/nix/store/q5i4csmxilm6x7zb0hpfhqimz0vv8wpb-Xcode_7.2.dmg’
> ---
>
> Xcode not found.
> 1. acquire Xcode_7.2.dmg from Apple
> 2. in a shell, execute:
>   XDG_RUNTIME_DIR=/tmp nix-prefetch-url file:///path/to/Xcode_7.2.dmg
> ---
>
> builder for ‘/nix/store/0n3b724i2n28qz9cls0fcymjmsvgalfl-Xcode_7.2.dmg.drv’ failed to produce output path ‘/nix/store/q5i4csmxilm6x7zb0hpfhqimz0vv8wpb-Xcode_7.2.dmg’
> error: build of ‘/nix/store/0n3b724i2n28qz9cls0fcymjmsvgalfl-Xcode_7.2.dmg.drv’ failed
### Steps to reproduce
1. Download the Xcode distribution from this link, it will require an Apple id: https://developer.apple.com/services-account/download?path=/Developer_Tools/Xcode_7.2.1/Xcode_7.2.1.dmg
2. Run the following command: `XDG_RUNTIME_DIR=/tmp nix-prefetch-url file:///path/to/Xcode_7.2.dmg`
3. Run `nix-build` on the expression i provided above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13624

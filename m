From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Wed, 18 Nov 2015 16:47:15 +0000
Message-ID: <11126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11126
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #10820. [I have a second less conservative version of the patch which I'll submit shortly.]

Main changes compared to #10820:
- use fetchurl to get the autoconf patch to avoid checking in a large file
- rebased against staging

Tested against the current nixpkgs-unstable channel (git hash 3087ef37bb35) and then rebased against staging.
- bzip2 byte-for-byte identical output (except for hashes)
- bzip2.crossDrv byte-for-byte identical output (except for hashes) with the following shell.nix script:
```
import <nixpkgs>
{
  crossSystem = {
    config = "i686-w64-mingw32";
    arch = "i686";
    libc = "msvcrt";
    platform = { };
    openssl.system = "mingw";
  };
}
```
Not tested:
- darwin (I have no access to hardware)

cc @aszlig @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11126
base-commit: baf30718ca5415dcd44767c3046a30d500a7ceb5

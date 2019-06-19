From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc debug RTS should not be stripped of debug symbols
Date: Wed, 19 Jun 2019 08:33:21 +0000
Message-ID: <63511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63511
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`libHSrts_debug-ghc8.6.4.so` is meant for debugging and hence is built with `-g3`. It seems
all the debug information is stripped when the library is installed as `dwarfdump` reports that
there are no debug symbols. THe installation process shouldn't strip any of the debug rts builds.

### Steps to reproduce

```
> ghc --print-libdir
/nix/store/kdvixnzqq44qnvcryxrispasfl7b335k-ghc-8.6.4/lib/ghc-8.6.4
> dwarfdump /nix/store/kdvixnzqq44qnvcryxrispasfl7b335k-ghc-8.6.4/lib/ghc-8.6.4/rts/libHSrts_debug-ghc8.6.4.so
```

Output should contain debugging symbols, but there is nothing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63511

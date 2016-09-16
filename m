From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-8.0.1 fails to build
Date: Fri, 16 Sep 2016 14:36:11 +0000
Message-ID: <18665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18665
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use the hydra cache, and building ghc from scratch fails with:

```
+ nix-build ./nixpkgs/default.nix --show-trace --keep-going -A ghc
these derivations will be built:
  /nix/store/v0ilaqhw242a76vfd64vm0jnxc84z67y-4d71cc89b4e9648f3fbb29c8fcd25d725616e265.drv
  /nix/store/9zrfwrgh6h3rp60figvgmq716gh2byim-ghc-8.0.1.drv
building path(s) ‘/nix/store/ww1rjwy5dgwrgmdjfkw7gv6wja42s3jh-4d71cc89b4e9648f3fbb29c8fcd25d725616e265’

trying https://git.haskell.org/ghc.git/patch/4d71cc89b4e9648f3fbb29c8fcd25d725616e265
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3558    0  3558    0     0   3364      0 --:--:--  0:00:01 --:--:--  3369
output path ‘/nix/store/ww1rjwy5dgwrgmdjfkw7gv6wja42s3jh-4d71cc89b4e9648f3fbb29c8fcd25d725616e265’ has sha256 hash ‘0nliizr2cpd8yz507v8dm55ylij25mmx2vzzs49pfbay317cls7q’ when ‘0syaxb4y4s2dc440qmrggb4vagvqqhb55m6mx12rip4i9qhxl8k0’ was expected
```

Fixing the hashes via

```
diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
index e607ef7..7043a4f 100644
--- a/pkgs/development/compilers/ghc/8.0.1.nix
+++ b/pkgs/development/compilers/ghc/8.0.1.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     ./relocation.patch

     # Fix https://ghc.haskell.org/trac/ghc/ticket/12130
-    (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/4d71cc89b4e9648f3fbb29c8fcd25d725616e265; sha256 = "0syaxb4y4s2dc440qmrggb4vagvqqhb55m6mx12rip4i9qhxl8k0"; })
+    (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/4d71cc89b4e9648f3fbb29c8fcd25d725616e265; sha256 = "0nliizr2cpd8yz507v8dm55ylij25mmx2vzzs49pfbay317cls7q"; })
     (fetchFilteredPatch { url = https://git.haskell.org/ghc.git/patch/2f8cd14fe909a377b3e084a4f2ded83a0e6d44dd; sha256 = "06zvlgcf50ab58bw6yw3krn45dsmhg4cmlz4nqff8k4z1f1bj01v"; })
   ] ++ stdenv.lib.optional stdenv.isLinux ./ghc-no-madv-free.patch;
```

(paranoid comments go here) gives

```
+ nix-build ./nixpkgs/default.nix --show-trace --keep-going -A ghc
these derivations will be built:
  /nix/store/1qimy4wwfrgbixhjsxd5wd2m79dxsqa0-ghc-8.0.1.drv
building ‘/nix/store/1qimy4wwfrgbixhjsxd5wd2m79dxsqa0-ghc-8.0.1.drv’ on ‘root@celty.lan’
unpacking sources
unpacking source archive /nix/store/h749gxjlwvjchp3b63pwx1lbfpl9bzpw-ghc-8.0.1-src.tar.xz
source root is ghc-8.0.1
setting SOURCE_DATE_EPOCH to timestamp 1463503024 of file ghc-8.0.1/utils/genprimopcode/Parser.hs
patching sources
applying patch /nix/store/qpc1bjhj7l04r5w03xmsi2l2kxw16i6v-ghc-8.x-dont-pass-linker-flags-via-response-files.patch
patching file compiler/main/SysTools.hs
Hunk #1 succeeded at 422 (offset 8 lines).
Hunk #2 succeeded at 944 (offset 8 lines).
applying patch /nix/store/8vgs9cgwpps4cgx7pl9zkzysqlnj1hv5-relocation.patch
patching file rts/Linker.c
Hunk #1 succeeded at 5855 (offset 174 lines).
applying patch /nix/store/yanmccnyidfqg80acw9nb76vjbr1g1wy-4d71cc89b4e9648f3fbb29c8fcd25d725616e265
patching file compiler/rename/RnPat.hs
Hunk #1 succeeded at 636 (offset 1 line).
Hunk #2 succeeded at 648 (offset 1 line).
patching file testsuite/tests/th/T12130.hs
patching file testsuite/tests/th/T12130a.hs
can't find file to patch at input line 57
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/testsuite/tests/th/all.T
|+++ b/testsuite/tests/th/all.T
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
builder for ‘/nix/store/1qimy4wwfrgbixhjsxd5wd2m79dxsqa0-ghc-8.0.1.drv’ failed with exit code 1
```
### Steps to reproduce

As above.
## Technical details
- System: NixOS: master
- Nix version: 1.11.2
- Nixpkgs version: master
### git-blame Ccs

@peti @globin @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18665

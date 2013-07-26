From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.8.1 build failure on stdenv-updates.
Date: Fri, 26 Jul 2013 17:40:03 +0000
Message-ID: <778.c21636356@nixpkgs.nixlore.dev>
In-Reply-To: <778@nixpkgs.nixlore.dev>
References: <778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/778#issuecomment-21636356
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! ppl needs `--with-host-libstdcxx`. 

Otherwise ppl is linked against a different `libstdc++` than the bootstrapped compiler, and chaos ensues.  . See http://gcc.gnu.org/install/configure.html.

```
diff --git a/pkgs/development/compilers/gcc/4.8/default.nix b/pkgs/development/compilers/gcc/4.8/default.nix
index 1435277..0ae6306 100644
--- a/pkgs/development/compilers/gcc/4.8/default.nix
+++ b/pkgs/development/compilers/gcc/4.8/default.nix
@@ -315,7 +315,7 @@ stdenv.mkDerivation ({
     ${if enableMultilib then "" else "--disable-multilib"}
     ${if enableShared then "" else "--disable-shared"}
     ${if enablePlugin then "--enable-plugin" else "--disable-plugin"}
-    ${if ppl != null then "--with-ppl=${ppl} --disable-ppl-version-check" else ""}
+    ${if ppl != null then "--with-ppl=${ppl} --disable-ppl-version-check --with-host-libstdcxx" else ""}
     ${optionalString (isl != null) "--with-isl=${isl}"}
     ${optionalString (cloog != null) "--with-cloog=${cloog} --disable-cloog-version-check --enable-cloog-backend=isl"}
     ${if langJava then
```

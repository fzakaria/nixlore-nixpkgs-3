From: "surr" <surr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to (cross-)compile wxMSW
Date: Sat, 15 Jun 2013 16:22:58 +0000
Message-ID: <612.c19499043@nixpkgs.nixlore.dev>
In-Reply-To: <612@nixpkgs.nixlore.dev>
References: <612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/612#issuecomment-19499043
X-GitHub-Login: surr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record.
Switching to gcc-4.6 solves problem.
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89d265c..698a850 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2160,7 +2160,7 @@ let
       cross = assert crossSystem != null; crossSystem;
     });

-  gcc_realCross = gcc47_realCross;
+  gcc_realCross = gcc46_realCross;

   gccCrossStageStatic = let
       isMingw = (stdenv.cross.libc == "msvcrt");
@@ -2199,8 +2199,8 @@ let

       # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
       # <http://hydra.nixos.org/build/4268232>), so don't even try.
-      langCC = (crossSystem == null
-                || crossSystem.config != "i686-pc-mingw32");
+      #langCC = (crossSystem == null
+      #          || crossSystem.config != "i686-pc-mingw32");
      });
     libc = libcCross;
     binutils = binutilsCross;

```

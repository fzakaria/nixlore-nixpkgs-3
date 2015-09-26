From: "Mathnerd314" <mathnerd314.gph+hs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibcLocales: fix tarball on Darwin
Date: Sat, 26 Sep 2015 03:33:52 +0000
Message-ID: <10069.patch.8b407d848213@nixpkgs.nixlore.dev>
In-Reply-To: <10069@nixpkgs.nixlore.dev>
References: <10069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10069/commits/8b407d8482138ac864a05fda61870cf46f00e13d
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd04e23e6ad4..d7c803d7a0be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6307,7 +6307,7 @@ let
   libcCross = assert crossSystem != null; libcCrossChooser crossSystem.libc;
 
   # Only supported on Linux
-  glibcLocales = if stdenv.isLinux then callPackage ../development/libraries/glibc/locales.nix { } else null;
+  glibcLocales = assert stdenv.isLinux; callPackage ../development/libraries/glibc/locales.nix { };
 
   glibcInfo = callPackage ../development/libraries/glibc/info.nix { };
 

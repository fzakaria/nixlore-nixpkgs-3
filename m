From: "Kevin Stock" <kevin@kevinstock.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspell, tla: use HTTPS instead of FTP
Date: Mon, 27 Apr 2020 23:35:51 +0000
Message-ID: <86155.patch.31cab045688f@nixpkgs.nixlore.dev>
In-Reply-To: <86155@nixpkgs.nixlore.dev>
References: <86155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86155/commits/31cab045688f3f4660d7a3ddd2bcc02e7277bbb2
X-GitHub-Login: kevinastock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftp.gnu.org intends to disable the FTP protocol for downloads on this
server, and strongly recommends using https instead.

(cherry picked from commit 295475a378a58d4ac344944b470eab2d3f97866e)
---
 pkgs/applications/version-management/arch/default.nix | 2 +-
 pkgs/development/libraries/aspell/default.nix         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/arch/default.nix b/pkgs/applications/version-management/arch/default.nix
index bc62004065b3..29e3300e154e 100644
--- a/pkgs/applications/version-management/arch/default.nix
+++ b/pkgs/applications/version-management/arch/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "tla-1.3.5";
   
   src = fetchurl {
-    url = "ftp://ftp.gnu.org/old-gnu/gnu-arch/" + name + ".tar.gz";
+    url = "https://ftp.gnu.org/old-gnu/gnu-arch/" + name + ".tar.gz";
     sha256 = "01mfzj1i6p4s8191cgd5850hds1zls88hkf9rb6qx1vqjv585aj0";
   };
 
diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
index ad0f910dcbf6..5b802c9fd70f 100644
--- a/pkgs/development/libraries/aspell/default.nix
+++ b/pkgs/development/libraries/aspell/default.nix
@@ -8,7 +8,7 @@ let
   # dictionary like Debian does.
   devaMapsSource = fetchzip {
     name = "aspell-u-deva";
-    url = "ftp://ftp.gnu.org/gnu/aspell/dict/mr/aspell6-mr-0.10-0.tar.bz2";
+    url = "https://ftp.gnu.org/gnu/aspell/dict/mr/aspell6-mr-0.10-0.tar.bz2";
     sha256 = "1v8cdl8x2j1d4vbvsq1xrqys69bbccd6mi03fywrhkrrljviyri1";
   };
 

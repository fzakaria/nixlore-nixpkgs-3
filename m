From: "Henry Till" <henrytill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: fix on darwin
Date: Thu, 26 Mar 2015 17:28:26 +0000
Message-ID: <7007.patch.5d59e78828df@nixpkgs.nixlore.dev>
In-Reply-To: <7007@nixpkgs.nixlore.dev>
References: <7007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7007/commits/5d59e78828dfcdcfd4a855ad2fabe86fa6aafcd3
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap and qt4 aren't supported on Darwin, but gtk2 is.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d2039624e04..db8291db0337 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2363,8 +2363,8 @@ let
   philter = callPackage ../tools/networking/philter { };
 
   pinentry = callPackage ../tools/security/pinentry {
-    gtk2 = if stdenv.isDarwin then null else gtk2;
-    qt4 = if stdenv.isDarwin then qt4 else null;
+    libcap = if stdenv.isDarwin then null else libcap;
+    qt4 = null;
   };
 
   pius = callPackage ../tools/security/pius { };

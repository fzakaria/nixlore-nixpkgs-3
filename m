From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ninja: use version attribute
Date: Sat, 11 May 2013 10:05:54 +0000
Message-ID: <521.patch.7f1509aba696@nixpkgs.nixlore.dev>
In-Reply-To: <521@nixpkgs.nixlore.dev>
References: <521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521/commits/7f1509aba6962b9972764252ffb3081583a6bda7
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to avoid the risk of downloading a different version than the package
name suggests (i.e. on the next version bump).
---
 pkgs/development/tools/build-managers/ninja/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
index b6f8e111f88e..6edf6d78878d 100644
--- a/pkgs/development/tools/build-managers/ninja/default.nix
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, unzip, python, asciidoc, re2c }:
 
 stdenv.mkDerivation rec {
-  name = "ninja-1.2.0";
+  name = "ninja-${version}";
+  version = "1.2.0";
 
   src = fetchurl {
-    url = "https://github.com/martine/ninja/archive/v1.2.0.zip";
+    url = "https://github.com/martine/ninja/archive/v${version}.zip";
     sha256 = "15ynh806ah37bqb57hcs3mj2g82900sncp6n3bssfggb4azgjlh3";
   };
 

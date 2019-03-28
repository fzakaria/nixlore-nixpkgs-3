From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] jl: Patch to work with MonadFail GHC 8.6 change
Date: Thu, 28 Mar 2019 17:59:44 +0000
Message-ID: <58498.patch.db7dc9472f95@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/db7dc9472f95fc8991645ddea0737d391e31a397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #57284
(cherry picked from commit 79e3dcb01371c3dc08633741f11b983136d308fe)
---
 pkgs/development/tools/jl/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jl/default.nix b/pkgs/development/tools/jl/default.nix
index 6ffe5ef80bf8..0d9ce143a834 100644
--- a/pkgs/development/tools/jl/default.nix
+++ b/pkgs/development/tools/jl/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, fetchFromGitHub
+{ mkDerivation, fetchFromGitHub, fetchpatch
 , aeson, aeson-pretty, attoparsec, base, bytestring, conduit, conduit-extra
 , containers, exceptions, mtl, optparse-simple, parsec, scientific, stdenv
 , text, unordered-containers, vector
@@ -12,6 +12,14 @@ mkDerivation rec {
     rev = "v${version}";
     sha256 = "1hlnwsl4cj0l4x8dxwda2fcnk789cwlphl9gv9cfrivl43mgkgar";
   };
+  patches = [
+    # MonadFail compatibility patch. Should be removed with the next release
+    (fetchpatch {
+      url = https://github.com/chrisdone/jl/commit/6d40308811cbc22a96b47ebe69ec308b4e9fd356.patch;
+      sha256 = "1pg92ffkg8kim5r8rz8js6fjqyjisg1266sf7p9jyxjgsskwpa4g";
+    })
+  ];
+
   isLibrary = true;
   isExecutable = true;
   libraryHaskellDepends = [

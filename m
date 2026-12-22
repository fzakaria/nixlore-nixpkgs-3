From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeswiki: add meta fields
Date: Tue, 22 Dec 2026 23:45:46 +0000
Message-ID: <606208.patch.455381217e2e@nixpkgs.nixlore.dev>
In-Reply-To: <606208@nixpkgs.nixlore.dev>
References: <606208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606208/commits/455381217e2ebd146a3457f1d6994602d0e97b2b
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeswiki/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index f79583e0a8df..b8f07d32668e 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  lib,
   fetchurl,
   unzip,
 }:
@@ -26,4 +27,11 @@ stdenv.mkDerivation {
     cp -R . $out/
     runHook postInstall
   '';
+
+  meta = {
+    description = "YesWiki is a wiki system written in PHP, including extensions making collaboration more simple.";
+    homepage = "https://yeswiki.net/";
+    maintainers = [ ];
+    license = lib.licenses.agpl3Only;
+  };
 }

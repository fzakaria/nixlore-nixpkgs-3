From: "bugworm" <bugworm@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] Fixed qt plugin path
Date: Thu, 20 Jul 2017 17:21:25 +0000
Message-ID: <27525.patch.1749de44b63c@nixpkgs.nixlore.dev>
In-Reply-To: <27525@nixpkgs.nixlore.dev>
References: <27525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27525/commits/1749de44b63cdf5f015087646b34e8eedf221a24
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtstyleplugin-kvantum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index 469ee1749692..a3b03c1e5c0a 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   postInstall= ''
     mkdir -p $out/$qtPluginPrefix/styles
-    mv $NIX_QT5_TMP/lib/qt-5.9/plugins/styles/libkvantum.so $out/$qtPluginPrefix/styles/libkvantum.so
+    mv $NIX_QT5_TMP/$qtPluginPrefix/styles/libkvantum.so $out/$qtPluginPrefix/styles/libkvantum.so
   '';
 
   meta = with stdenv.lib; {

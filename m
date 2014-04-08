From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve python library determinism.
Date: Tue, 08 Apr 2014 23:13:27 +0000
Message-ID: <2176.patch.190138f2d2fe@nixpkgs.nixlore.dev>
In-Reply-To: <2176@nixpkgs.nixlore.dev>
References: <2176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2176/commits/190138f2d2fe3d7554ad539284b2bc0401ca498c
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Make the core python libraries deterministic.
2) Make the python libraries created by glib deterministic.
---
 pkgs/development/interpreters/python/2.7/default.nix | 1 +
 pkgs/development/libraries/glib/default.nix          | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index e9277ce2dafb..7853a39a7ba5 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -71,6 +71,7 @@ let
       '';
 
     NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-msse2";
+    DETERMINISTIC_BUILD = 1;
 
     setupHook = ./setup-hook.sh;
 
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 033a1def3ce7..9ee8d8498aac 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
        export XDG_DATA_DIRS="${desktop_file_utils}/share:${shared_mime_info}/share"
     '';
 
-  postInstall = ''rm -rvf $out/share/gtk-doc'';
+  DETERMINISTIC_BUILD = 1;
 
   passthru = {
      gioModuleDir = "lib/gio/modules";

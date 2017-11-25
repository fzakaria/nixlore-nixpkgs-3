From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] vdrPlugin.vnsiserver 1.5.1 -> 1.8.0
Date: Sat, 25 Nov 2017 22:28:30 +0000
Message-ID: <32050.patch.f3897b95d91f@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/f3897b95d91f5f24b57561fe50e04e96d30139ff
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 212d1c86ade3..ec7d9ae38a9f 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -159,7 +159,7 @@
 
   vnsiserver = let
     name = "vnsiserver";
-    version = "1.5.1";
+    version = "1.8.0";
   in stdenv.mkDerivation {
 
     name = "vdr-${name}-${version}";
@@ -168,10 +168,11 @@
 
     installFlags = [ "DESTDIR=$(out)" ];
 
-    src = fetchgit {
-      url = "https://github.com/FernetMenta/vdr-plugin-${name}.git";
-      sha256 = "0yhyakqs71v1ygp27zm8y8sfxbm7mz8xg8xqh0gn1gmsznd8s791";
+    src = fetchFromGitHub {
+      repo = "vdr-plugin-${name}";
+      owner = "FernetMenta";
       rev = "refs/tags/v${version}";
+      sha256 = "0n7idpxqx7ayd63scl6xwdx828ik4kb2mwz0c30cfjnmnxxd45lw";
     };
 
     meta = with stdenv.lib; {

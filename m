From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fixup darwin build
Date: Tue, 09 Jul 2019 11:47:31 +0000
Message-ID: <64500.patch.d4e194a1315e@nixpkgs.nixlore.dev>
In-Reply-To: <64500@nixpkgs.nixlore.dev>
References: <64500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64500/commits/d4e194a1315eccae521f4ce79452f759e63b338d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by a patch suggested upstream
---
 pkgs/development/libraries/mesa/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 1f1962d64023..fb32bf3f963f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -96,6 +96,12 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/mesa/mesa/commit/f6556ec7d126b31da37c08d7cb657250505e01a0.patch";
       sha256 = "0z6phi8hbrbb32kkp1js7ggzviq7faz1ria36wi4jbc4in2392d9";
     })
+    ++ lib.optional stdenv.isDarwin
+      (fetchpatch { # https://bugs.freedesktop.org/show_bug.cgi?id=111016
+        name = "allow-glx-without-drivers.diff";
+        url = "https://gitlab.freedesktop.org/mesa/mesa/commit/b8ace41f5b0.diff";
+        sha256 = "0p15axc2927w8vbxs4rwqi6fc6v2cz8x6syxlj860zwwvj12ls6m";
+      })
     ++ lib.optionals (lib.versionOlder version "19.1.0") [
       # do not prefix user provided d3d-drivers-path
       (fetchpatch {

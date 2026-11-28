From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] poezio: add missing runtime dependencies
Date: Sat, 28 Nov 2026 16:18:57 +0000
Message-ID: <594621.patch.c3bf9c2fad16@nixpkgs.nixlore.dev>
In-Reply-To: <594621@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621/commits/c3bf9c2fad16902047efdcb9c692e3d6499db2d4
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poezio/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
index 834cd4ea8701..9b3951cc06d0 100644
--- a/pkgs/by-name/po/poezio/package.nix
+++ b/pkgs/by-name/po/poezio/package.nix
@@ -29,6 +29,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     dependency-groups
     setuptools
     slixmpp
+    aiodns
+    pycares
+    pyasn1
+    pyasn1-modules
   ];
 
   optional-dependencies = {
@@ -79,5 +83,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://poez.io";
     changelog = "https://codeberg.org/poezio/poezio/src/tag/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ haansn08 ];
   };
 })

From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-ce: 2.5.8 -> 2.5.9
Date: Thu, 24 Dec 2026 21:56:03 +0000
Message-ID: <607056.patch.b4e5fa5871d0@nixpkgs.nixlore.dev>
In-Reply-To: <607056@nixpkgs.nixlore.dev>
References: <607056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607056/commits/b4e5fa5871d0a2aa8c34d8fdbc688ed9b09ad46c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pygame-community/pygame-ce/releases/tag/2.5.9
---
 .../development/python-modules/pygame-ce/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 7d31cbe4cc36..d80b282e7678 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pygame-ce";
-  version = "2.5.8";
+  version = "2.5.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygame-community";
     repo = "pygame-ce";
     tag = finalAttrs.version;
-    hash = "sha256-1aUrnTllhaMjsCd/vVQ6aPDgcUdjBTPTeLzfrI6YLCI=";
+    hash = "sha256-5tTDm2sbhqKwgSUnDaUEIlGfw8rCbm5mcsIa6486qUA=";
     # Unicode files cause different checksums on HFS+ vs. other filesystems
     postFetch = "rm -rf $out/docs/reST";
   };
@@ -77,10 +77,10 @@ buildPythonPackage (finalAttrs: {
     # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
     ''
       substituteInPlace pyproject.toml \
-        --replace-fail "meson-python<=0.20.0" "meson-python" \
-        --replace-fail "meson<=1.11.2" "meson" \
-        --replace-fail "ninja<=1.13.0" "ninja" \
-        --replace-fail "cython<=3.2.9" "cython" \
+        --replace-fail "meson-python<=0.22.1" "meson-python" \
+        --replace-fail "meson<=1.12.1" "meson" \
+        --replace-fail "ninja<=1.13.2" "ninja" \
+        --replace-fail "cython<=3.3.0" "cython" \
         --replace-fail "sphinx<=8.2.3" "sphinx" \
         --replace-fail "astroid<4.0.0" "astroid" \
         --replace-fail "sphinx-autoapi<=3.6.0" "sphinx-autoapi" \

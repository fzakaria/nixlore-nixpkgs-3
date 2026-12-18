From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/92] spandsp3: use libtoolize on darwin
Date: Fri, 18 Dec 2026 20:43:17 +0000
Message-ID: <604396.patch.b905dbc8cb4c@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/b905dbc8cb4c87ca8d90c5f3d3be85359c3f1402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e9f138f395c8cf7b37e47b0e53bb1c1b3e0e3d8)
---
 pkgs/development/libraries/spandsp/3.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/spandsp/3.nix b/pkgs/development/libraries/spandsp/3.nix
index f67372876257..9b4a3d6346b6 100644
--- a/pkgs/development/libraries/spandsp/3.nix
+++ b/pkgs/development/libraries/spandsp/3.nix
@@ -27,6 +27,13 @@
         libjpeg
       ];
 
+      # 3.1 added a Darwin branch to autogen.sh that requires Homebrew's
+      # glibtoolize; the libtool package provides it as libtoolize
+      postPatch = previousAttrs.postPatch + ''
+        substituteInPlace autogen.sh \
+          --replace-fail 'version_compare glibtoolize' 'version_compare libtoolize'
+      '';
+
       disabledTests = previousAttrs.disabledTests ++ [
         # Need /dev/spandsp, like pseudo_terminal_tests
         "sprt_tests"

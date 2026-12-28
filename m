From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame: backport upstream fixes for Clang 23 errors
Date: Mon, 28 Dec 2026 07:16:46 +0000
Message-ID: <608371.patch.9d41926c18f0@nixpkgs.nixlore.dev>
In-Reply-To: <608371@nixpkgs.nixlore.dev>
References: <608371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608371/commits/9d41926c18f07d0fd2283c90d5dd08e9a5873b5c
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- apollo/apollo.cpp: worked around error with Clang 23.1.3
  https://github.com/mamedev/mame/commit/9079d4b05cbdc7bff196bcec0ae8a78cc59f82c5
- devices/sound/okim6258.cpp: fixed compile on Clang 23.1.3
  https://github.com/mamedev/mame/commit/88b514cee30d5b463d5dc0bc8e65133d444701bb
- ymfm: fix -Warray-bounds error on Clang 23 for the OPN engine
  https://github.com/mamedev/mame/commit/5f595975d6d1d172e225e2fea9a3cdffc7d450e9

Fixes mame build on aarch64-darwin.
---
 pkgs/by-name/ma/mame/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/ma/mame/package.nix b/pkgs/by-name/ma/mame/package.nix
index bffc46c95d8d..90eb332ad99a 100644
--- a/pkgs/by-name/ma/mame/package.nix
+++ b/pkgs/by-name/ma/mame/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   alsa-lib,
   sdl3,
   sdl3-ttf,
@@ -116,6 +117,23 @@ stdenv.mkDerivation (finalAttrs: {
     # that you run MAME changing to install directory, so we add absolute paths
     # here
     ./001-use-absolute-paths.diff
+
+    # These fix `error: variable '<something> set but not used` on Clang 23.
+    (fetchpatch {
+      url = "https://github.com/mamedev/mame/commit/9079d4b05cbdc7bff196bcec0ae8a78cc59f82c5.patch";
+      hash = "sha256-4dEwzFL9j8KvOZbdtzLA91ablEGbmMmwa6PPiUbs2lU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/mamedev/mame/commit/88b514cee30d5b463d5dc0bc8e65133d444701bb.patch";
+      hash = "sha256-J9gUCTaQ33M47f1omKkKVxmqkv3QqigoCUUL7caUq9w=";
+    })
+    # And another Clang 23 fix:
+    # `error: array index <something> is past the end of the array (that has
+    # type 'const std::unique_ptr<fm_operator<ymfm::opn_registers_base<false>>>[12]')`
+    (fetchpatch {
+      url = "https://github.com/mamedev/mame/commit/5f595975d6d1d172e225e2fea9a3cdffc7d450e9.patch";
+      hash = "sha256-QUwH2ys1NA/cn9bjOaib60/bIv1/+oQzokhrEDyI+eU=";
+    })
   ];
 
   # Since the bug described in https://github.com/NixOS/nixpkgs/issues/135438,

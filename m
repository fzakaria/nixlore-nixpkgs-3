From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] elfutils: skip tests on i686
Date: Sat, 12 Dec 2026 15:19:43 +0000
Message-ID: <601400.patch.0ea21dfc6c82@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/0ea21dfc6c824e1e14f0f316ffcb887d370b6a2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151943.1c1naoAEq2pVnP3ymPQ9cTv5HCK7ocKwbdQK_9Hbf8c@z>

See comment.
---
 pkgs/by-name/el/elfutils/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 5dcad764a54c..937346047700 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -133,8 +133,11 @@ stdenv.mkDerivation (finalAttrs: {
     !stdenv.hostPlatform.isMusl
     # Test suite tries using `uname` to determine whether certain tests
     # can be executed, so we need to match build and host platform exactly.
-    && (stdenv.hostPlatform == stdenv.buildPlatform);
-  doInstallCheck = !stdenv.hostPlatform.isMusl && (stdenv.hostPlatform == stdenv.buildPlatform);
+    && (stdenv.hostPlatform == stdenv.buildPlatform)
+    # Tries to run things on host /bin/sh, which is not i686, and gets very confused.
+    # This may need to be extended to other targets that do 32-bit-on-64-bit shenanigans.
+    && !stdenv.hostPlatform.isi686;
+  doInstallCheck = finalAttrs.doCheck;
 
   passthru.updateScript = gitUpdater {
     url = "https://sourceware.org/git/elfutils.git";

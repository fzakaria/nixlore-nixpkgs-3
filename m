From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: reserve space for Swift install names on Darwin
Date: Tue, 22 Dec 2026 17:22:59 +0000
Message-ID: <606039.patch.ea8270d88685@nixpkgs.nixlore.dev>
In-Reply-To: <606039@nixpkgs.nixlore.dev>
References: <606039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606039/commits/ea8270d88685e1702a0db1bca93b66e0aa462d87
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 39110918fb8e..21350355f86d 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   replaceVars,
   buildPackages,
@@ -71,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Reserve space for install_name_tool when linking Swift binaries.
+    (fetchpatch {
+      url = "https://github.com/Kitware/CMake/commit/e21ddd46daad4a6d094a0f98ecbc80d551ce1b7e.patch";
+      hash = "sha256-xi9PUr6kIzkmoNK/2hjsw1j3Bqke7gRLeUnNsYDnM3M=";
+    })
+
     (replaceVars ./darwin-binary-paths.patch {
       sw_vers = lib.getExe' darwin.DarwinTools "sw_vers";
       vm_stat = lib.getExe' darwin.system_cmds "vm_stat";

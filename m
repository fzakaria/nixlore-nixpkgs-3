From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] v8: paxmark mksnapshot
Date: Thu, 08 Dec 2016 03:34:45 +0000
Message-ID: <20995.patch.8c2244c1aa22@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995/commits/8c2244c1aa22f22d077e17ad12543f7a1a328968
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/4.5.nix     | 7 +++++++
 pkgs/development/libraries/v8/default.nix | 8 +++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/v8/4.5.nix b/pkgs/development/libraries/v8/4.5.nix
index 655ccf1ccf38..6c4b5f566064 100644
--- a/pkgs/development/libraries/v8/4.5.nix
+++ b/pkgs/development/libraries/v8/4.5.nix
@@ -116,6 +116,13 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  preBuild = stdenv.lib.optional ((builtins.compareVersions version "4.3") >= 0)
+    ''
+       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES $makeFlags $buildFlags mksnapshot
+       paxmark m out/Release/mksnapshot
+    '';
+
+
   # the `libv8_libplatform` target is _only_ built as a static library,
   # and is expected to be statically linked in when needed.
   # see the following link for further commentary:
diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index 2c6e818b4e12..c8e9d4affa85 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -164,7 +164,13 @@ stdenv.mkDerivation rec {
   ];
 
   enableParallelBuilding = true;
-
+  
+  preBuild = stdenv.lib.optional ((builtins.compareVersions version "4.3") >= 0) 
+    ''
+       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES $makeFlags $buildFlags mksnapshot
+       paxmark m out/Release/mksnapshot
+    '';
+  
   # the `libv8_libplatform` target is _only_ built as a static library,
   # and is expected to be statically linked in when needed.
   # see the following link for further commentary:

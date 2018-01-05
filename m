From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cpupower: Enable cross-compilation
Date: Fri, 05 Jan 2018 19:51:13 +0000
Message-ID: <33480.patch.f8e1635e6d9f@nixpkgs.nixlore.dev>
In-Reply-To: <33480@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480/commits/f8e1635e6d9f42c6d4cb0f1451dd5d58531d0f0e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cpupower/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index d6d529627e24..c148b6cb5045 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -5,6 +5,7 @@ stdenv.mkDerivation {
 
   src = kernel.src;
 
+  nativeBuildInputs = [ gettext ];
   buildInputs = [ coreutils pciutils gettext ];
 
   configurePhase = ''
@@ -15,7 +16,7 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
-    make
+    make CROSS=${stdenv.cc.targetPrefix}
   '';
 
   installPhase = ''

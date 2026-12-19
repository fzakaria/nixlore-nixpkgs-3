From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miriway: 26.08.1 -> 26.11.1
Date: Sat, 19 Dec 2026 03:15:11 +0000
Message-ID: <604502.patch.20ee960fc899@nixpkgs.nixlore.dev>
In-Reply-To: <604502@nixpkgs.nixlore.dev>
References: <604502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604502/commits/20ee960fc899ede1941bb48926c8a1e8cf0b00a5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miriway/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index 08f96817b18e..07648b00b3a8 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -19,20 +19,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miriway";
-  version = "26.08.1";
+  version = "26.11.1";
 
   src = fetchFromGitHub {
     owner = "Miriway";
     repo = "Miriway";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VnZuiTSeq/3TwHhoxcYSd36I/KI3MrGdKE1Gz4nmbjU=";
+    hash = "sha256-DSU8iPN+kDDV/6AJzyk57OH4GFuDGomAaujt3OacjZQ=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'DESTINATION /usr/lib/systemd' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/systemd'
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs = [

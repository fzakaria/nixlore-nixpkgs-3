From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orca-slicer: add updateScript
Date: Mon, 28 Dec 2026 15:39:10 +0000
Message-ID: <608542.patch.e221555dd386@nixpkgs.nixlore.dev>
In-Reply-To: <608542@nixpkgs.nixlore.dev>
References: <608542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608542/commits/e221555dd38641c56aa668766ae6b9a7e3b06297
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 48a676aff93c..62d42642eb1a 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -30,6 +30,7 @@
   libsecret,
   libpng,
   mpfr,
+  nix-update-script,
   nlopt,
   opencascade-occt_8,
   openssl,
@@ -276,6 +277,8 @@ clangStdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
+
     # SolveSpace constraint solver used by the Design tab, built the way upstream's
     # deps/SLVS does (upstream's own CMakeLists builds only a demo and installs nothing).
     slvs = clangStdenv.mkDerivation {

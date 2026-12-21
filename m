From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/90] nano: fix cross compilation
Date: Mon, 21 Dec 2026 11:50:53 +0000
Message-ID: <605470.patch.4966752e60df@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/4966752e60dfed6e9022c23a53eab67aad815fba
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nano/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index bf8522b0e45f..c8cb3198fa98 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  fetchpatch,
   ncurses,
   texinfo,
   writeScript,
@@ -38,6 +39,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-87aI9Q10WM1s/OoSAKja10Bf6S2nA2IA637PQkgMmb4=";
   };
 
+  patches = [
+    # gnulib: fix missing declaration of close() when the open() replacement
+    # is used, which happens when cross-compiling
+    (fetchpatch {
+      url = "https://github.com/coreutils/gnulib/commit/c73ea2687f88759a7f68f6f8a881b458b85520bd.patch";
+      includes = [ "lib/open.c" ];
+      hash = "sha256-Ncrg7cMrudB7D2OsGuKuQZ15PN3FgO6UVPU9CXHgqAY=";
+    })
+  ];
+
   nativeBuildInputs = [ texinfo ] ++ lib.optional enableNls gettext;
   buildInputs = [ ncurses ] ++ lib.optional (!enableTiny) file;
 

From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] v8_6_x: 6.9.427.14 -> 6.9.454
Date: Sun, 21 Apr 2019 19:58:00 +0000
Message-ID: <59981.patch.470a28c6ade5@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981/commits/470a28c6ade5181c9fbcc2a9e1d299426c15b7ee
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index 85d0c0d91bb5..63dd7342e6f1 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -116,7 +116,7 @@ in
 
 stdenv.mkDerivation rec {
   name = "v8-${version}";
-  version = "6.9.427.14";
+  version = "6.9.454";
 
   inherit doCheck;
 
@@ -124,7 +124,7 @@ stdenv.mkDerivation rec {
     owner = "v8";
     repo = "v8";
     rev = version;
-    sha256 = "13d50iz87qh7v8l8kjky8wqs9rvz02pgw74q8crqi5ywnvvill1x";
+    sha256 = "16ij9jwg7i1kvzl2752lkr19wfb578049p0l913kk4hlnnbw6srr";
   };
 
   postUnpack = ''
@@ -165,6 +165,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ gn ninja pkgconfig ];
   buildInputs = [ python glib ];
 
+  # Bypass a linker error (fixed in binutils 2.32)
+  NIX_LDFLAGS = "--no-fatal-warnings";
+
   buildPhase = ''
     ninja -C out.gn/${arch}.release/
   '';

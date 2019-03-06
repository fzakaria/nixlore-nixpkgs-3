From: "scaroo" <scaroo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: add hw video decoding, fix wrapper
Date: Wed, 06 Mar 2019 18:28:05 +0000
Message-ID: <56973.patch.1da0f0bd5ca9@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973/commits/1da0f0bd5ca9ff552540772dc072b865c294ed29
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix wrapper creation when putting libva in dlopen search path.
---
 .../applications/networking/browsers/chromium/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index eef8e653122a..70732ce6937c 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -90,13 +90,13 @@ in stdenv.mkDerivation {
 
   outputs = ["out" "sandbox"];
 
-  buildCommand = let
+  buildCommand = with stdenv.lib; let
     browserBinary = "${chromium.browser}/libexec/chromium/chromium";
     getWrapperFlags = plugin: "$(< \"${plugin}/nix-support/wrapper-flags\")";
-    libPath = stdenv.lib.makeLibraryPath (
-      versionAtLeast version "72" && stdenv.lib.optional VAAPISupport libva
+    libPath = makeLibraryPath (
+      optional (versionAtLeast version "72" && VAAPISupport) libva
     );
-  in with stdenv.lib; ''
+  in ''
     mkdir -p "$out/bin"
 
     eval makeWrapper "${browserBinary}" "$out/bin/chromium" \

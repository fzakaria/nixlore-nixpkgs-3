From: "Stefan Siegl" <stefan.siegl@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] v8_6_x: fix hard-coded architecture
Date: Sun, 24 Sep 2017 10:02:27 +0000
Message-ID: <29726.patch.e14ac35238c8@nixpkgs.nixlore.dev>
In-Reply-To: <29726@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726/commits/e14ac35238c8733add6d785cae64d6e8fbfc469e
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index 8a48e224530e..384c6d7d9841 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -140,14 +140,14 @@ stdenv.mkDerivation rec {
   buildInputs = [ python glib ];
 
   buildPhase = ''
-    ninja -C out.gn/x64.release/
+    ninja -C out.gn/${arch}.release/
   '';
 
   enableParallelBuilding = true;
 
   installPhase = ''
-    install -vD out.gn/x64.release/d8 "$out/bin/d8"
-    install -vD out.gn/x64.release/mksnapshot "$out/bin/mksnapshot"
+    install -vD out.gn/${arch}.release/d8 "$out/bin/d8"
+    install -vD out.gn/${arch}.release/mksnapshot "$out/bin/mksnapshot"
     mkdir -p "$out/lib"
     for f in libicui18n.so libicuuc.so libv8_libbase.so libv8_libplatform.so libv8.so; do
         install -vD out.gn/${arch}.release/$f "$out/lib/$f"

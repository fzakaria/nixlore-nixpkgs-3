From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expect: fix Darwin linkage
Date: Sat, 29 Aug 2015 19:25:25 +0000
Message-ID: <9534.patch.5a29688877e6@nixpkgs.nixlore.dev>
In-Reply-To: <9534@nixpkgs.nixlore.dev>
References: <9534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9534/commits/5a29688877e64057647a0dea48c688941817fc2f
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

expect's build system doesn't seem to provide the proper linker flags
for the expect programs to be able to find libexpect on Darwin. (Stuff
like this should really just use libtool. *sigh*). Setting
DYLD_LIBRARY_PATH is an inelegant hack, but it gets the job done
without risking affecting other platforms.
---
 pkgs/tools/misc/expect/default.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index c91d418d870e..6f2539ccd98f 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -23,19 +23,26 @@ stdenv.mkDerivation {
     "--exec-prefix=\${out}"
   ];
 
-  postInstall = ''
-    for i in $out/bin/*; do
-      wrapProgram $i \
-        --prefix PATH : "${tcl}/bin" \
-        --prefix TCLLIBPATH ' ' $out/lib/*
-    done
-  '';
+  postInstall =
+    let darwinFlags =
+      if stdenv.isDarwin
+      then "--prefix DYLD_LIBRARY_PATH : $out/lib/expect${version}"
+      else "";
+    in ''
+      for i in $out/bin/*; do
+        wrapProgram $i \
+          --prefix PATH : "${tcl}/bin" \
+          --prefix TCLLIBPATH ' ' $out/lib/* \
+          ${darwinFlags}
+      done
+    ''
+  ;
 
   meta = with stdenv.lib; {
     description = "A tool for automating interactive applications";
     homepage = http://expect.nist.gov/;
     license = "Expect";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ wkennington ];
   };
 }

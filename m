From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aucatctl: simplify expression and add suggestions
Date: Sat, 14 Mar 2020 08:36:27 +0000
Message-ID: <82556.patch.3c8d74a46715@nixpkgs.nixlore.dev>
In-Reply-To: <82556@nixpkgs.nixlore.dev>
References: <82556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82556/commits/3c8d74a46715aa7a30a7f7db99d4089be5e56954
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/aucatctl/default.nix | 32 ++++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/audio/aucatctl/default.nix b/pkgs/applications/audio/aucatctl/default.nix
index 1a4cab7c746b..ca9394b6ee59 100644
--- a/pkgs/applications/audio/aucatctl/default.nix
+++ b/pkgs/applications/audio/aucatctl/default.nix
@@ -3,33 +3,33 @@
 stdenv.mkDerivation rec {
   pname = "aucatctl";
   version = "0.1";
+
   src = fetchurl {
     url = "http://www.sndio.org/${pname}-${version}.tar.gz";
     sha256 = "524f2fae47db785234f166551520d9605b9a27551ca438bd807e3509ce246cf0";
   };
 
-  buildInputs = [ sndio ] ++ stdenv.lib.optionals stdenv.isLinux [ libbsd ];
+  buildInputs = [ sndio ]
+    ++ stdenv.lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isBSD)
+    libbsd;
 
   outputs = [ "out" "man" ];
 
-  prePatch = stdenv.lib.optionalString stdenv.isLinux ''
-    # Required patching to build on Linux.
-    substituteInPlace Makefile \
-      --replace '-lsndio' '-lsndio -lbsd' \
-      --replace '/usr/local' '${placeholder "out"}'
-
-    # Fix warning about implicit declaration of function 'strlcpy'
-    substituteInPlace aucatctl.c \
-      --replace '#include <string.h>' '#include <bsd/string.h>'
-  '';
+  preBuild = ''
+    makeFlagsArray+=("PREFIX=$out")
+  '' + stdenv.lib.optionalString
+    (!stdenv.isDarwin && !stdenv.hostPlatform.isBSD) ''
+      makeFlagsArray+=(LDADD="-lsndio -lbsd")
 
-  postInstall = ''
-    moveToOutput share/man $man
-  '';
+      # Fix warning about implicit declaration of function 'strlcpy'
+      substituteInPlace aucatctl.c \
+        --replace '#include <string.h>' '#include <bsd/string.h>'
+    '';
 
   meta = with stdenv.lib; {
-    description = "The aucatctl utility sends MIDI messages to control sndiod and/or aucat volumes";
-    homepage = http://www.sndio.org;
+    description =
+      "The aucatctl utility sends MIDI messages to control sndiod and/or aucat volumes";
+    homepage = "http://www.sndio.org";
     license = licenses.isc;
     maintainers = with maintainers; [ sna ];
     platforms = platforms.unix;

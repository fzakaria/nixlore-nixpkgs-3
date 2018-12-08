From: "Tom Bereknyei" <tom@rebelliondefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] Core gawkextlib also sets up gawk build-in lib
Date: Sat, 08 Dec 2018 09:27:36 +0000
Message-ID: <51721.patch.fc7c89652b17@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/fc7c89652b1714de2f4e41b3aa7603b83577bf4d
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix       | 15 ++++++---------
 pkgs/tools/text/gawk/setup-hook-extlib.sh |  1 +
 2 files changed, 7 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/tools/text/gawk/setup-hook-extlib.sh

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index b4876f5df439..704ff96321db 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -18,7 +18,8 @@ let
       nativeBuildInputs =
         [ autoconf automake libtool autoreconfHook pkgconfig texinfo gettext ];
 
-      buildInputs = [ gawk gawkextlib ] ++ extraDeps;
+      buildInputs = [ gawk ] ++ extraDeps;
+      propagatedBuildInputs = [ gawkextlib ];
 
       configureFlags = [
         "--with-gawkextlib=${gawkextlib}/lib/"
@@ -57,10 +58,12 @@ let
     };
   gawkextlib = (buildGawkextlibExtension "lib" []).overrideAttrs (old: {
     configureFlags = [];
-    buildInputs = [ gawk ];
+    propagatedBuildInputs = [];
     postInstall = ''
       cp ../lib/gawkextlib.h $out/lib/.
     '';
+    setupHook = ./setup-hook-extlib.sh;
+    awklibpath = "${gawk}/lib/gawk";
   });
 in {
 
@@ -82,11 +85,5 @@ in {
   redis       = buildGawkextlibExtension "redis"       [ hiredis      ];
   xml         = buildGawkextlibExtension "xml"         [ expat        ];
   timex       = buildGawkextlibExtension "timex"       [              ];
-
-  select = (buildGawkextlibExtension "select" [ more ]).overrideAttrs (old: {
-    # Needed for tests
-    preCheck = ''
-      AWKLIBPATH=${gawk}/lib/gawk
-    '';
-  });
+  select      = buildGawkextlibExtension "select"      [ more         ];
 }
diff --git a/pkgs/tools/text/gawk/setup-hook-extlib.sh b/pkgs/tools/text/gawk/setup-hook-extlib.sh
new file mode 100644
index 000000000000..88565479ed32
--- /dev/null
+++ b/pkgs/tools/text/gawk/setup-hook-extlib.sh
@@ -0,0 +1 @@
+export AWKLIBPATH="${AWKLIBPATH-}${AWKLIBPATH:+:}"@awklibpath@:@out@/lib

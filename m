From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] Improve getAllInputs recursiveness
Date: Sun, 12 Apr 2020 20:51:19 +0000
Message-ID: <85103.patch.e6f9600513a9@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/e6f9600513a92ee24cf96e7db6706cfb8655fd7d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 41 ++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index e0cca9a630bf..022fce03efe4 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -77,7 +77,9 @@ let
         gnutls guile libevent p11-kit unbound xorg.libXext freetype xorg.libICE
         libpng_apng kmod libgcrypt curl libkrb5 libssh2 nghttp2 libtool nettle
         glib libselinux utillinux xorg.libX11 xorg.libxcb xorg.libXdmcp libxslt cracklib
-        linux-pam xorg.libXau libxml2 sqlite readline bison zlib libffi
+        linux-pam xorg.libXau libxml2 sqlite readline bison zlib libffi openssl ncurses
+        # Note we add perl itself here, not any library of it
+        perl xorg.xorgproto expat xz fontconfig xorg.libXfixes llvm
       ];
     };
     # recursive function that goes deep through the dependency graph of a given
@@ -91,24 +93,29 @@ let
         pkg:
         if builtins.isAttrs pkg then
           let
-            inEncyclopedia = lib.lists.any (
-              knownPkg:
-              # From some reason, pkg == knownPkg doesn't work :/ don't know
-              # why... Never the less this should be good enough
-              pkg.name == knownPkg.name
-            ) encyclopedia.skipDivingInto;
-            inEncyclopedia_ = builtins.trace "${pkg.name} in Encyclopedia: ${builtins.toJSON inEncyclopedia}" inEncyclopedia;
-            diveCheck = (
-              if inEncyclopedia then
-                false
-              else
-                (pkg.buildInputs != [] || pkg.propagatedBuildInputs != [])
-            );
+            inEncyclopedia =
+              inputPkg:
+              lib.lists.any (
+                knownPkg:
+                if builtins.isAttrs inputPkg then
+                  # builtins.trace "testing ${inputPkg.name} if in encyclopedia: ${builtins.toJSON (inputPkg.name == knownPkg.name)}" inputPkg.name == knownPkg.name
+                  inputPkg.name == knownPkg.name
+                else
+                  false
+                ) encyclopedia.skipDivingInto
+            ;
+            notInEncyclopedia = 
+              inputPkg:
+              !(inEncyclopedia inputPkg)
+            ;
+            hasInputs = pkg.buildInputs != [] || pkg.propagatedBuildInputs != [];
           in
-            if diveCheck then
+            if !(inEncyclopedia pkg) && hasInputs then
               let
-                # deeperPkgs = builtins.trace "inspecting ${pkg.name}" pkg.buildInputs ++ pkg.propagatedBuildInputs;
-                deeperPkgs = pkg.buildInputs ++ pkg.propagatedBuildInputs;
+                # From some reason, pkg == knownPkg doesn't work :/ don't know
+                # why... Never the less this should be good enough
+                deeperPkgs = builtins.filter notInEncyclopedia (pkg.buildInputs ++ pkg.propagatedBuildInputs);
+                deeperPkgs_ = builtins.trace "deeper is ${builtins.toJSON deeperPkgs}" deeperPkgs;
                 currentPkgs = pkgsFound ++ pkgs;
               in
                 (getAllInputs deeperPkgs currentPkgs)

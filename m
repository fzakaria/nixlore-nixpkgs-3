From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] Work around bug in stdenv generic setup
Date: Tue, 06 Dec 2016 09:02:52 +0000
Message-ID: <20941.patch.31bdc2f770b2@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941/commits/31bdc2f770b28e7bfc46d24f665dad3c7c888810
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 16 ++++++++--------
 pkgs/stdenv/generic/setup.sh              |  2 ++
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index c8e3d8b4cc82..f132c0b44a38 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -123,20 +123,20 @@ stdenv.mkDerivation {
       # This confuses libtool.  So add it to the compiler tool search
       # path explicitly.
       if [ -e "${cc_solib}/lib64" -a ! -L "${cc_solib}/lib64" ]; then
-        ccLDFlags+=" -L${cc_solib}/lib64"
-        ccCFlags+=" -B${cc_solib}/lib64"
+        ccLDFlags="$ccLDFlags -L${cc_solib}/lib64"
+        ccCFlags="$ccCFlags -B${cc_solib}/lib64"
       fi
-      ccLDFlags+=" -L${cc_solib}/lib"
-      ccCFlags+=" -B${cc_solib}/lib"
+      ccLDFlags="$ccLDFlags -L${cc_solib}/lib"
+      ccCFlags="$ccCFlags -B${cc_solib}/lib"
 
       ${optionalString cc.langVhdl or false ''
-        ccLDFlags+=" -L${zlib.out}/lib"
+        ccLDFlags="$ccLDFlags -L${zlib.out}/lib"
       ''}
 
       # Find the gcc libraries path (may work only without multilib).
       ${optionalString cc.langAda or false ''
         basePath=`echo ${cc_solib}/lib/*/*/*`
-        ccCFlags+=" -B$basePath -I$basePath/adainclude"
+        ccCFlags="$ccCFlags -B$basePath -I$basePath/adainclude"
         gnatCFlags="-aI$basePath/adainclude -aO$basePath/adalib"
         echo "$gnatCFlags" > $out/nix-support/gnat-cflags
       ''}
@@ -253,10 +253,10 @@ stdenv.mkDerivation {
       # some linkers on some platforms don't support specific -z flags
       hardening_unsupported_flags=""
       if [[ "$($ldPath/ld -z now 2>&1 || true)" =~ un(recognized|known)\ option ]]; then
-        hardening_unsupported_flags+=" bindnow"
+        hardening_unsupported_flags="$hardening_unsupported_flags bindnow"
       fi
       if [[ "$($ldPath/ld -z relro 2>&1 || true)" =~ un(recognized|known)\ option ]]; then
-        hardening_unsupported_flags+=" relro"
+        hardening_unsupported_flags="$hardening_unsupported_flags relro"
       fi
 
       substituteAll ${./add-flags.sh} $out/nix-support/add-flags.sh
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 154fdefd789c..cf2db233aa15 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -403,6 +403,8 @@ substitute() {
     content="$(cat "$input"; printf "%s" X)"
     content="${content%X}"
 
+    #TODO: This is buggy. It thinks "A+=B" is a variable called "A+" being assigned to "B"
+    #and messes it up.
     for ((n = 2; n < ${#params[*]}; n += 1)); do
         p="${params[$n]}"
 

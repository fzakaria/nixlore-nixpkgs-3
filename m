From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: symlink all programs that do not need wrapping
Date: Wed, 27 Dec 2017 16:04:37 +0000
Message-ID: <33110.patch.fdfcae0ea00e@nixpkgs.nixlore.dev>
In-Reply-To: <33110@nixpkgs.nixlore.dev>
References: <33110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33110/commits/fdfcae0ea00e39a2ea90aa61bdd22f7735d785b4
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 0dcae204824d..83584569fa6d 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -141,10 +141,12 @@ stdenv.mkDerivation {
     '')
 
     + ''
-      # Create a symlink to as (the assembler).
-      if [ -e $ldPath/${targetPrefix}as ]; then
-        ln -s $ldPath/${targetPrefix}as $out/bin/${targetPrefix}as
-      fi
+      # Create symlinks to programs that do not need wraps
+      for exe in addr2line coffdump gprof nm readelf strip ar dlltool objcopy size sysdump as dllwrap objdump srconv windmc c++filt elfedit nlmconv ranlib strings windres; do 
+        if [ -e $ldPath/${targetPrefix}$exe ]; then
+           ln -s $ldPath/${targetPrefix}$exe $out/bin/${targetPrefix}$exe
+        fi
+      done
 
     '' + (if !useMacosReexportHack then ''
       wrap ${targetPrefix}ld ${./ld-wrapper.sh} ''${ld:-$ldPath/${targetPrefix}ld}

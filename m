From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] swapspace: update module
Date: Mon, 18 May 2020 21:47:05 +0000
Message-ID: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
In-Reply-To: <88093@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093/commits/b95508166ba88c5eb769c1112e85c498c2b49b32
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on reviews from langston-barrett, flokli and peterhoeg, thanks!
---
 nixos/modules/services/system/swapspace.nix  | 11 ++----
 pkgs/os-specific/linux/swapspace/default.nix | 37 +++++++++++---------
 2 files changed, 23 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
index d3a10641c75c..10058a5db888 100644
--- a/nixos/modules/services/system/swapspace.nix
+++ b/nixos/modules/services/system/swapspace.nix
@@ -22,7 +22,7 @@ in {
         type = types.path;
         default = "/var/lib/swap";
         description = ''
-          Location of the swap files. This directory will be restrticted to root.
+          Location of the swap files. This directory will be restricted to root.
         '';
       };
 
@@ -66,16 +66,12 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [ "d '${cfg.path}' 0700 - - - - " ];
     systemd.services.swapspace = with pkgs; {
       description = "SwapSpace Daemon";
-      preStart = ''
-        mkdir -p "${cfg.path}"
-        chmod 700 "${cfg.path}"
-      '';
       serviceConfig = {
         Type = "simple";
-        ExecStart =
-          ''${pkgs.swapspace}/sbin/swapspace --swappath="${cfg.path}"''
+        ExecStart = ''${pkgs.swapspace}/bin/swapspace --swappath="${cfg.path}"''
           + optionalString (cfg.cooldown != null)
           " --cooldown=${toString cfg.cooldown}"
           + optionalString (cfg.minSwapSize != null)
@@ -85,7 +81,6 @@ in {
         Restart = "always";
         RestartSec = 30;
       };
-      after = [ "local-fs.target" "systemd-udev-settle.service" ];
       wantedBy = [ "multi-user.target" ];
     };
   };
diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
index 890021c277cf..48d27649cd1b 100644
--- a/pkgs/os-specific/linux/swapspace/default.nix
+++ b/pkgs/os-specific/linux/swapspace/default.nix
@@ -1,16 +1,18 @@
-{ stdenv, fetchgit, autoconf, automake, utillinux }:
+{ stdenv, lib, fetchFromGitHub, autoreconfHook, utillinux }:
 
 stdenv.mkDerivation rec {
+  pname = "swapspace";
   version = "1.17";
-  name = "swapspace-${version}";
 
-  src = fetchgit {
-    url = "https://github.com/Tookmund/Swapspace.git";
-    rev = "refs/tags/v${version}";
+  src = fetchFromGitHub {
+    owner = "Tookmund";
+    repo = "Swapspace";
+    rev = "v${version}";
     sha256 = "06xvmyy1fp94h00k9nn929j00ca3w12fiz07wf9az6srxa8i4ndz";
-    fetchSubmodules = false;
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   patchPhase = ''
     sed -e 's@"mkswap"@"${utillinux}/bin/mkswap"@' \
       -e 's@"/sbin/swapon"@"${utillinux}/bin/swapon"@' \
@@ -18,21 +20,22 @@ stdenv.mkDerivation rec {
       -i src/support.c src/swaps.c
   '';
 
-  enableParallelBuilding = true;
-
-  buildInputs = [ autoconf automake ];
-
-  preConfigure = ''
-    autoreconf -i
+  postInstall = ''
+    mkdir $out/bin
+    mv $out/sbin/swapspace $out/bin/swapspace
+    # This should be an empty directory, fail if not
+    rmdir $out/sbin
+    rm -r $out/var
   '';
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://github.com/Tookmund/Swapspace";
-    description =
-      "Dynamically add and remove swapfiles based on memory pressure";
-    license = licenses.gpl3;
+    description = "Dynamically add and remove swapfiles based on memory pressure";
+    license = licenses.gpl2;
     maintainers = with maintainers; [ wmertens ];
     platforms = platforms.linux;
   };

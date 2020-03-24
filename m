From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 15:13:55 +0000
Message-ID: <83234.c603297657@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603297657
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the small nitpicks above, I've had a few more ideas that should simplify the wrapping IMO. They are too broad to write in a review so allow me @kwohlfahrt to suggest a full patch here that includes some changes already suggested in the review. Feel free to apply / commit only some or none, it's just my diff but **it is tested**.
```patch
diff --git c/pkgs/applications/editors/quartus-prime/default.nix w/pkgs/applications/editors/quartus-prime/default.nix
index a222b63287d..ab7d0356736 100644
--- c/pkgs/applications/editors/quartus-prime/default.nix
+++ w/pkgs/applications/editors/quartus-prime/default.nix
@@ -25,7 +25,7 @@ let
 
   quartus = stdenv.mkDerivation rec {
     version = "19.1.0.670";
-    pname = "quartus-prime-lite";
+    pname = "quartus-prime-lite-unwrapped";
 
     src = let
       require = {name, sha256}: requireFile {
@@ -68,6 +68,7 @@ let
       copyComponent = component: "cp ${component} $TEMP/${component.name}";
       # leaves enabled: quartus, modelsim_ase, devinfo
       disabledComponents = [
+        # WHY?
         "quartus_help"
         "quartus_update"
         # not modelsim_ase
@@ -97,17 +98,17 @@ let
   };
 
   desktopItem = makeDesktopItem {
-    name = quartus.name;
+    name = "quartus-prime-lite";
     exec = "quartus";
     icon = "quartus";
     desktopName = "Quartus";
-    genericName = "Quartus FPGA IDE";
+    genericName = "Quartus Prime";
     categories = "Development;";
   };
 
 # I think modelsim_ase/linux/vlm checksums itself, so use FHSUserEnv instead of `patchelf`
 in buildFHSUserEnv rec {
-  name = "quartus-prime-lite";
+  name = "quartus-prime-lite"; # wrapped
 
   targetPkgs = pkgs: with pkgs; [
     # quartus requirements
@@ -139,40 +140,58 @@ in buildFHSUserEnv rec {
   ];
 
   passthru = {
-    inherit quartus;
+    unwrapped = quartus;
   };
 
   extraInstallCommands = let
-    quartusExecutables = (map (c: "quartus/bin/quartus_${c}") [
+    quartusExecutables = (map (c: "quartus_${c}") [
       "asm" "cdb" "cpf" "drc" "eda" "fit" "jbcc" "jli" "map" "pgm" "pow"
       "sh" "si" "sim" "sta" "stp" "tan"
-    ]) ++ [ "quartus/bin/quartus" ];
+    ]) ++ [ "quartus" ];
 
-    qsysExecutables = (map (c: "quartus/sopc_builder/bin/qsys-${c}") [
+    qsysExecutables = (map (c: "qsys-${c}") [
       "generate" "edit" "script"
     ]);
+    # Should we install all executables ?
+    modelsimExecutables = (map (c: c) [
+      "vsim" "vlog" "vlib"
+    ]);
   in ''
     mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications
-
-    mkdir -p $out/quartus/bin
-    mkdir -p $out/quartus/sopc_builder/bin
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+    # handle icon - the size chosen here is roughly the size of the real
+    mkdir -p $out/share/icons/128x128
+    ln -s ${quartus}/licenses/images/dc_quartus_panel_logo.png $out/share/icons/128x128/quartus.png
 
+    mkdir -p $out/bin
+    # What's gonna come out of the runScript attribute
     WRAPPER=$out/bin/${name}
-    EXECUTABLES="${lib.concatStringsSep " " (quartusExecutables ++ qsysExecutables)}"
+    echo using wrapper script $WRAPPER
 
-    for executable in $EXECUTABLES; do
-        echo "#!${stdenv.shell}" >> $out/$executable
-        echo "$WRAPPER ${quartus}/$executable \$@" >> $out/$executable
-    done
+    # Every group of executables is located in a different path inside $quartus
 
-    cd $out
-    chmod +x $EXECUTABLES
-    # link into $out/bin so executables become available on $PATH
-    ln --symbolic --relative --target-directory ./bin $EXECUTABLES
+    for executable in ${lib.concatStringsSep " " (quartusExecutables)}; do
+        echo wrapping ${quartus}/quartus/bin/$executable
+        echo "#!${stdenv.shell}" >> $out/bin/$executable
+        echo "$WRAPPER ${quartus}/quartus/bin/$executable \$@" >> $out/bin/$executable
+        chmod +x $out/bin/$executable
+    done
+    for executable in ${lib.concatStringsSep " " (qsysExecutables)}; do
+        echo wrapping ${quartus}/quartus/sopc_builder/bin/$executable
+        echo "#!${stdenv.shell}" >> $out/bin/$executable
+        echo "$WRAPPER ${quartus}/quartus/sopc_builder/bin/$executable \$@" >> $out/bin/$executable
+        chmod +x $out/bin/$executable
+    done
+    for executable in ${lib.concatStringsSep " " (modelsimExecutables)}; do
+        echo wrapping ${quartus}/modelsim_ase/bin/$executable
+        echo "#!${stdenv.shell}" >> $out/bin/$executable
+        echo "$WRAPPER ${quartus}/modelsim_ase/bin/$executable \$@" >> $out/bin/$executable
+        chmod +x $out/bin/$executable
+    done
   '';
 
+  # This is the real wrapper
   runScript = writeScript "${name}-wrapper" ''
-    exec $@
+    exec -a "$1" $@
   '';
 }
```
BTW for reference, as for my original idea regarding implementing this idea of wrapping via symlinking `$out/bin/${name}` to the executables named as in `${quartus}/quartus/bin/` (https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-565758484), I've managed to realize it's not possible yet due to how `buildFHSUserEnv` calls what's in `runScript`. See https://github.com/NixOS/nixpkgs/pull/83296 .

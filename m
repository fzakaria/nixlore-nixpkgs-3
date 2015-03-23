From: "Jordan Woehr" <jordanwoehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add function for creating cross compiler derivations from ct-ng configurations.
Date: Mon, 23 Mar 2015 17:43:39 +0000
Message-ID: <6952.patch.2437f464b1fc@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952/commits/2437f464b1fc00340fc6b9f7ef9b72e99655be20
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-cross/ctng-build.nix        | 152 ++++++++++++++++++
 .../compilers/gcc-cross/package-map.nix       |  30 ++++
 2 files changed, 182 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc-cross/ctng-build.nix
 create mode 100644 pkgs/development/compilers/gcc-cross/package-map.nix

diff --git a/pkgs/development/compilers/gcc-cross/ctng-build.nix b/pkgs/development/compilers/gcc-cross/ctng-build.nix
new file mode 100644
index 000000000000..ab549d2f839a
--- /dev/null
+++ b/pkgs/development/compilers/gcc-cross/ctng-build.nix
@@ -0,0 +1,152 @@
+{ pkgs }:
+let
+
+  inherit (builtins) filter head length readFile tail toFile;
+  inherit (pkgs) stdenv writeScript crosstool-ng;
+  inherit (pkgs.lib) any attrNames attrValues concatStringsSep getVersion
+                     hasPrefix hasSuffix last listToAttrs filterAttrs init
+                     mapAttrs mapAttrs' mapAttrsToList nameValuePair
+                     replaceChars splitString toLower;
+
+  # Random helpers
+  stringContains = thing: s: (length (splitString thing s)) != 1;
+
+  stripQuotes = replaceChars ["\"" "'"] ["" ""];
+
+  stripSpace = replaceChars [" " "\t"] ["" ""];
+
+  replaceInString = old: new: s: concatStringsSep new (splitString old s);
+
+  # Returns true if the value v is in the list l
+  contains = v: l: any (x: x == v) l;
+
+  # Function to convert a config file to a set
+  cfgToSet = cfg: let
+    cfgList = splitString "\n" (readFile cfg);
+    cfgFiltered = filter (s: !(hasPrefix "#" s) && (stripSpace s) != "") cfgList;
+    cfgAttrList = map (s:
+      let eqSplit = splitString "=" s;
+      # Accounts for equal signs in the value
+      in nameValuePair (head eqSplit) (concatStringsSep "=" (tail eqSplit))
+    ) cfgFiltered;
+  in listToAttrs cfgAttrList;
+
+  # Convert from a set to a config string
+  setToCfg = set: concatStringsSep "\n" (mapAttrsToList (n: v: n + "=" + v) set);
+
+  # Create a set of dependencies to their versions from the configuration set
+  parseVersions = set:
+    if (any (s: hasSuffix "CUSTOM_LOCATION" s || stringContains "LINARO" s) (attrNames set))
+    || (any (s: stringContains "linaro" s) (attrValues set))
+      then throw "Custom source locations and linaro versions are unsupported."
+      else mapAttrs' (n: v:
+        let k = toLower (head (tail (splitString "_" n)));
+        in nameValuePair
+          (stripQuotes (
+            if k == "kernel" then set.CT_KERNEL
+            else if k == "cc" then set.CT_CC
+            else if k == "libc" then set.CT_LIBC
+            else k))
+          (stripQuotes v)
+        )
+        (filterAttrs (n: v: hasSuffix "_VERSION" n && (length (splitString "_" n) == 3)) set);
+
+  # Returns a map of package names and versions to fetchurl derivations
+  sourcesMap = import ./package-map.nix { inherit pkgs; };
+
+  # Supports finding the same extensions supported by ct-ng's extract function
+  getExt = s: let
+    l = splitString "." s;
+    last1 = last l;
+    last2 = last (init l);
+  in if contains last1 [ "tgz" "tar" "zip" ] then last1
+     else if last2 == "tar" && contains last1 [ "xz" "lzma" "bz2" "gz" ] then "tar." + last1
+     else throw "Unknown file extension.";
+in {
+  mkCrossToolchain = { name, config, toolchainPrefix ? "", additionalInputs ? [] }:
+  let
+    # Set that maps config names to config values
+    cfgSet = cfgToSet config;
+
+    # List of dependencies' calculated parameters
+    depInfo = mapAttrs (n: v: rec {
+      srcTar = sourcesMap."${n}"."${v}".out;
+      base = "${n}-${v}";
+      ext = getExt srcTar;
+      full = base + "." + ext;
+    }) (parseVersions cfgSet);
+
+    altHomeDir = "dummy_home";
+    localTarDir = "tars";
+    buildDir = "build";
+
+  in stdenv.mkDerivation rec {
+    inherit name;
+
+    buildInputs = [ crosstool-ng ] ++ additionalInputs;
+
+    prefix = toolchainPrefix;
+
+    builder = writeScript "builder.sh" ''
+      source $stdenv/setup
+      mkdir -p $out
+
+      # Where ct-ng might put stuff
+      mkdir -p ./${altHomeDir}
+      # Where tarballs go so ct-ng doesn't fetch them from the internet
+      mkdir -p ./${localTarDir}
+      # Where extracted sources go so we can patch what we need to
+      mkdir -p ./${buildDir}/src
+
+      cp ${generatedConfig} .config
+      # Fix out directory
+      substituteAllInPlace .config
+
+      # Copy tarballs from nix store to tarball directory
+      ${concatStringsSep "\n" (
+        map (d: "cp ${d.srcTar} ./${localTarDir}/${d.full}") (attrValues depInfo)
+      )}
+
+      ct-ng build
+    '';
+
+    generatedConfig = toFile (name + ".config") (setToCfg (
+      # In the configuration values, replace all instances of ${HOME} with
+      # ${CT_TOP_DIR}/dummy_home and override parameters for nix builds
+
+      (mapAttrs (n: v: replaceInString "\${HOME}" "\${CT_TOP_DIR}/${altHomeDir}" v) cfgSet) // {
+        # These overrides are required for all configs because of how nix
+        # builds and stores build products.
+
+        CT_WORK_DIR = "\"\${CT_TOP_DIR}/${buildDir}\"";
+
+        CT_TARGET_ALIAS = "\"${toolchainPrefix}\"";
+
+        # Install to the correct output directory.
+        CT_PREFIX_DIR = "\"@out@\"";
+
+        # This option makes the install directory read-only but nix will take
+        # care of that for us. Build fails without this since ct-ng doesn't have
+        # the permissions to perform this.
+        CT_INSTALL_DIR_RO = "n";
+
+        # This is unnecessary because we get a clean environment with nix.
+        CT_RM_RF_PREFIX_DIR = "n";
+
+        # Don't try to download anything
+        CT_FORBID_DOWNLOAD = "y";
+
+        # No need to save tarballs because they are in the nix store.
+        CT_SAVE_TARBALLS = "n";
+
+        # Location where we place tarballs from the nix store.
+        CT_LOCAL_TARBALLS_DIR = "\"\${CT_TOP_DIR}/${localTarDir}\"";
+
+        # Support as many formats as possible since we don't know what format
+        # of source archive we'll be getting from existing nix expressions
+        CT_CONFIGURE_has_lzma = "y";
+        CT_CONFIGURE_has_xz = "y";
+      }
+    ));
+  };
+}
diff --git a/pkgs/development/compilers/gcc-cross/package-map.nix b/pkgs/development/compilers/gcc-cross/package-map.nix
new file mode 100644
index 000000000000..d49f8d6d8c18
--- /dev/null
+++ b/pkgs/development/compilers/gcc-cross/package-map.nix
@@ -0,0 +1,30 @@
+{ pkgs }:
+let
+  inherit (builtins) hasAttr singleton;
+  inherit (pkgs) fetchurl;
+  inherit (pkgs.lib) concatStringsSep fold getVersion splitString substring;
+  mkAttr = name: ver: sha256: let
+    origDer = if name == "gcc" then pkgs.gcc.cc
+              else if name == "mpc" then pkgs.libmpc
+              else if name == "isl" && substring 0 4 ver == "0.12" then pkgs.isl_0_12
+              else pkgs."${name}";
+    origUrls = if hasAttr "urls" origDer.src
+                  then origDer.src.urls
+                  else singleton origDer.src.url;
+    origVer = getVersion origDer;
+  in { "${name}"."${ver}" = fetchurl {
+      urls = map (u: concatStringsSep ver (splitString origVer u)) origUrls;
+      inherit sha256;
+  };};
+in
+fold (v: a: a // v) {} [
+  (mkAttr "binutils" "2.25"   "08r9i26b05zcwb9zxb6zllpfdiiicdfsgbpsjlrjmvx3rxjzrpi2")
+  (mkAttr "gcc"      "4.9.2"  "1pbjp4blk2ycaa6r3jmw4ky5f1s9ji3klbqgv8zs2sl5jn1cj810")
+  (mkAttr "cloog"    "0.18.1" "15j19gb078vmbpvwcx143h6cn98456jfvjw4zsa5z1qlvm70ll02")
+  (mkAttr "gmp"      "6.0.0a" "1bwsfmf0vrx3rwl4xmi5jhhy3v1qx1xj0m7p9hb0fvcw9f09m3kz")
+  (mkAttr "isl"      "0.12.2" "1d0zs64yw6fzs6b7kxq6nh9kvas16h8b43agwh30118jjzpdpczl")
+  (mkAttr "linux"    "3.18.1" "13m0s2m0zg304w86yvcmxgbjl41c4kc420044avi8rnr1xwcscsq")
+  (mkAttr "glibc"    "2.20"   "1g6ysvk15arpi7c1f1fpx5slgfr2k3dqd5xr0yvijajp1m0xxq9p")
+  (mkAttr "mpc"      "1.0.2"  "1264h3ivldw5idph63x35dqqdzqqbxrm5vlir0xyx727i96zaqdm")
+  (mkAttr "mpfr"     "3.1.2"  "0sqvpfkzamxdr87anzakf9dhkfh15lfmm5bsqajk02h1mxh3zivr")
+]

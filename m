From: "Nathan Yong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] helix-cli: init at 2018.1.1705517
Date: Tue, 09 Oct 2018 03:10:30 +0000
Message-ID: <48091.patch.5bb7cdca5e64@nixpkgs.nixlore.dev>
In-Reply-To: <48091@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091/commits/5bb7cdca5e64dd6775d768160e9580592041b302
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Perforce client already exists under pkgs/applications/version-management/p4v/.
This change packages the accompanying CLI utilities for Perforce, under
the new name "Helix".
---
 maintainers/maintainer-list.nix               |  5 +++
 .../version-management/helix-cli/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/version-management/helix-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd79376b14d3..680e04f0e985 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2907,6 +2907,11 @@
     github = "nathan-gs";
     name = "Nathan Bijnens";
   };
+  nathyong = {
+    email = "nathyong@users.noreply.github.com";
+    github = "nathyong";
+    name = "Nathan Yong";
+  };
   nckx = {
     email = "github@tobias.gr";
     github = "nckx";
diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
new file mode 100644
index 000000000000..7a230d66522f
--- /dev/null
+++ b/pkgs/applications/version-management/helix-cli/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, patchelf }:
+
+stdenv.mkDerivation rec {
+  name = "helix-cli-${version}";
+  version = "2018.1.1705517";
+
+  src = fetchurl {
+    url = "https://cdist2.perforce.com/perforce/r18.1/bin.linux26x86_64/p4";
+    sha256 = "770c38fbd3726bd11abfd450900d492b41b5bd6049703a063fca20d1a70ecdc6";
+  };
+
+  buildCommand = ''
+    mkdir -p $out/bin/
+    cp $src $out/bin/p4
+    chmod +x $out/bin/p4
+
+    chmod +w $out/bin/p4
+
+    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $libPath \
+      $out/bin/p4
+
+    chmod -w $out/bin/p4
+  '';
+
+  libPath = stdenv.lib.makeLibraryPath
+    [ stdenv.cc.libc ];
+
+  meta = {
+    description = "Helix Command-Line Client (p4)";
+    homepage = https://www.perforce.com;
+    license = stdenv.lib.licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ stdenv.lib.maintainers.nathyong ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1e2930a83c8..46b087e1c86b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17024,6 +17024,8 @@ with pkgs;
 
   hashit = callPackage ../tools/misc/hashit { };
 
+  helix-cli = callPackage ../applications/version-management/helix-cli { };
+
   hello = callPackage ../applications/misc/hello { };
   hello-unfree = callPackage ../applications/misc/hello-unfree { };
 

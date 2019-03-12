From: "Nea" <nea@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: init at 9.0.0
Date: Tue, 12 Mar 2019 21:39:35 +0000
Message-ID: <57542.patch.e058581f7ea9@nixpkgs.nixlore.dev>
In-Reply-To: <57542@nixpkgs.nixlore.dev>
References: <57542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57542/commits/e058581f7ea9d8bd630379f1a637e27515d5f65b
X-GitHub-Login: nsultova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Johannes Lötzsch <git@johannesloetzsch>
---
 maintainers/maintainer-list.nix               | 10 +++++
 .../development/tools/misc/ghidra/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/misc/ghidra/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index be9721d961d3..216e76e1520f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2087,6 +2087,11 @@
     github = "j-keck";
     name = "Jürgen Keck";
   };
+  j03 = {
+    email = "git@johannesloetzsch";
+    github = "johannesloetzsch";
+    name = "Johannes Lötzsch";
+  };
   jagajaga = {
     email = "ars.seroka@gmail.com";
     github = "jagajaga";
@@ -3281,6 +3286,11 @@
     github = "ndowens";
     name = "Nathan Owens";
   };
+  nea = {
+    email = "neda.sultova@gmail.com";
+    github = "N-eA";
+    name = "Neda Sultova";
+  };
   neeasade = {
     email = "nathanisom27@gmail.com";
     github = "neeasade";
diff --git a/pkgs/development/tools/misc/ghidra/default.nix b/pkgs/development/tools/misc/ghidra/default.nix
new file mode 100644
index 000000000000..1e1ec6fec35e
--- /dev/null
+++ b/pkgs/development/tools/misc/ghidra/default.nix
@@ -0,0 +1,42 @@
+{ pkgs,
+  stdenv,
+  fetchurl,
+  unzip
+}:
+
+stdenv.mkDerivation rec {
+  version = "9.0.0";
+  name = "ghidra-${version}";
+
+  src = fetchurl {
+            url = "https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip";
+            sha256 = "1cnngzy1rpf9bmglff7zarm3lzybggl2zca826xwvpmr4j8d4r9v";
+        };
+  
+  buildInputs = [unzip];
+
+  dontBuild = true;
+  
+  installPhase = ''    
+      mkdir -p $out/bin
+      cp -r * $out
+      echo -e "#!/usr/bin/env sh\n PATH=\$PATH:${pkgs.openjdk11}/bin \$(dirname \$0)/../ghidraRun" > $out/bin/ghidraRun
+      chmod +x $out/bin/ghidraRun
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Software reverse engineering suite";
+
+    longDescription = ''
+      A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission
+      '';
+
+    homepage = https://ghidra-sre.org/;
+
+    license = licenses.asl20;
+
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nea j03 ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4e345545207..a21c8c142062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23366,5 +23366,6 @@ in
   newlibCross = callPackage ../development/misc/newlib {
     stdenv = crossLibcStdenv;
   };
-
+  
+  ghidra = callPackage ../development/tools/misc/ghidra { };
 }

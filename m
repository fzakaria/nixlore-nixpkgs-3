From: "Acyuta" <acyuta108@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: init at 3.1.5
Date: Mon, 25 Feb 2019 22:37:44 +0000
Message-ID: <56387.patch.585716fcd0c0@nixpkgs.nixlore.dev>
In-Reply-To: <56387@nixpkgs.nixlore.dev>
References: <56387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56387/commits/585716fcd0c0f2274960becabd4afe64d9bb0c81
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  5 +++
 pkgs/development/web/cypress/default.nix | 43 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/web/cypress/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e39fb49a732..2ec4287eb9bd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -98,6 +98,11 @@
     github = "acowley";
     name = "Anthony Cowley";
   };
+  acyuta108 = {
+    email = "acyuta108@gmail.com";
+    github = "acyuta108";
+    name = "Acyuta C";
+  };
   adamt = {
     email = "mail@adamtulinius.dk";
     github = "adamtulinius";
diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
new file mode 100644
index 000000000000..3f3883700b70
--- /dev/null
+++ b/pkgs/development/web/cypress/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, pkgs, fetchurl, atomEnv, gtk2-x11, unzip }:
+
+let
+  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
+
+in stdenv.mkDerivation rec {
+  name = "cypress";
+  src = fetchurl {
+    url = "https://cdn.cypress.io/desktop/3.1.5/linux64/cypress.zip";
+    sha256 = "19ilnb0ww8zvzxv0pq0qsjy6zp789c26rw6559j8q2s3f59jqv05";
+  };
+
+  buildInputs = [ unzip ];
+
+  phases = "unpackPhase fixupPhase";
+
+  targetPath = "$out/Cypress/3.1.5";
+
+  unpackPhase = ''
+    mkdir -p ${targetPath}
+    unzip $src -d ${targetPath}
+  '';
+
+  rpath = with pkgs; lib.makeLibraryPath [
+    atomEnv.libPath
+    gtk2-x11
+  ];
+
+  fixupPhase = ''
+    patchelf \
+      --set-interpreter "${dynamic-linker}" \
+      --set-rpath "${rpath}:${targetPath}/Cypress" \
+      ${targetPath}/Cypress/Cypress
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Fast, easy and reliable testing for anything that runs in a browser";
+    homepage = https://www.cypress.io/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.acyuta108 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 345eaa5e8941..c166375c6df4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -154,6 +154,8 @@ in
 
   corgi = callPackage ../development/tools/corgi { };
 
+  cypress = callPackage ../development/web/cypress { };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit dhall-nix;
   };

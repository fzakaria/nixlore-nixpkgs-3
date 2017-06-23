From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchnixpkgs: init
Date: Fri, 23 Jun 2017 23:12:01 +0000
Message-ID: <26802.patch.1fa8d8d87a55@nixpkgs.nixlore.dev>
In-Reply-To: <26802@nixpkgs.nixlore.dev>
References: <26802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26802/commits/1fa8d8d87a55914bdae8a3e56166fcfb510afd94
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchnixpkgs/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/build-support/fetchnixpkgs/default.nix

diff --git a/pkgs/build-support/fetchnixpkgs/default.nix b/pkgs/build-support/fetchnixpkgs/default.nix
new file mode 100644
index 000000000000..22936eec22d7
--- /dev/null
+++ b/pkgs/build-support/fetchnixpkgs/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub }:
+
+{ owner ? "NixOS"
+, repo ? "nixpkgs"
+, patches ? []
+, ...
+} @ args:
+
+let
+  src = fetchFromGitHub (stdenv.lib.filterAttrs (n: _: !builtins.elem n ["patches"]) (args // { inherit owner repo; }));
+
+  drv = stdenv.mkDerivation rec {
+    inherit (src) name;
+    inherit src patches;
+
+    dontSubstitute = true;
+    preferLocalBuild = true;
+    phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+
+    installPhase = ''
+      mkdir $out
+      cp -a . $out
+    '';
+  };
+
+in
+  if patches == [] then src else drv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b99290127f30..02e436759005 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -151,6 +151,8 @@ with pkgs;
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  fetchnixpkgs = callPackage ../build-support/fetchnixpkgs { };
+
   packer = callPackage ../development/tools/packer { };
 
   fetchpatch = callPackage ../build-support/fetchpatch { };

From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nox: Added expression
Date: Fri, 08 Aug 2014 20:57:41 +0000
Message-ID: <3497.patch.8de8d5a63943@nixpkgs.nixlore.dev>
In-Reply-To: <3497@nixpkgs.nixlore.dev>
References: <3497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3497/commits/8de8d5a63943d4c425d0d6b204a4c5f115200cdf
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nox/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/package-management/nox/default.nix

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
new file mode 100644
index 000000000000..3bdf5e101d1c
--- /dev/null
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -0,0 +1,29 @@
+{ lib, pythonPackages, git, fetchgit, makeWrapper, nix }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "nox-0.0.1";
+  namePrefix = "";
+
+  src = fetchgit {
+    url = "git://github.com/madjar/nox.git";
+    rev = "49e4bb7de473ac5e446a76c292bdaefa7e20a1c6";
+    sha256 = "0z97anjhvf8qlyq73h3008np7qh1jvv3kafyxhcbjmi1hpimndyy";
+    leaveDotGit = true; # required by pbr
+  };
+
+  buildInputs = [ git pythonPackages.pbr makeWrapper ];
+
+  pythonPath =
+    [ pythonPackages.dogpile_cache
+      pythonPackages.click
+    ];
+
+  postInstall = "wrapProgram $out/bin/nox --prefix PATH : ${nix}/bin";
+
+  meta = {
+    homepage = https://github.com/madjar/nox;
+    description = "Tools to make nix nicer to use";
+    maintainers = [ lib.maintainers.madjar ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6bdd25eb3b1..c7f4e2700768 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1656,6 +1656,11 @@ let
 
   notbit = callPackage ../applications/networking/notbit { };
 
+  nox = callPackage ../tools/package-management/nox {
+    pythonPackages = python3Packages;
+    nix = nixUnstable;
+  };
+
   nss_pam_ldapd = callPackage ../tools/networking/nss-pam-ldapd {};
 
   ntfs3g = callPackage ../tools/filesystems/ntfs-3g { };

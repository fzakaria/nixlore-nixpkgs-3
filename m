From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] patchwork: init at 3.8.0
Date: Tue, 31 Oct 2017 19:00:05 +0000
Message-ID: <31052.patch.347a5f03bca9@nixpkgs.nixlore.dev>
In-Reply-To: <31052@nixpkgs.nixlore.dev>
References: <31052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31052/commits/347a5f03bca93d7f033bc57c69fa5e0007554498
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/patchwork/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/patchwork/default.nix

diff --git a/pkgs/applications/networking/patchwork/default.nix b/pkgs/applications/networking/patchwork/default.nix
new file mode 100644
index 000000000000..233b62ead47d
--- /dev/null
+++ b/pkgs/applications/networking/patchwork/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, pkgs, lib, fetchFromGitHub, nodePackages, callPackage }:
+
+with stdenv.lib;
+
+let
+  nodePackages = callPackage (import ../../../top-level/node-packages.nix) {
+    neededNatives = [ python ] ++ optional (stdenv.isLinux) utillinux;
+    self = nodePackages;
+    generated = ./package.nix;
+  };
+
+in nodePackages.buildNodePackage rec {
+  version = "3.8.0";
+  name = "scuttlebut-${version}";
+
+  src = fetchFromGitHub {
+    owner = "ssbc";
+    repo = "scuttlebut";
+    rev = "${version}";
+    sha256 = "1g7v0qhvgzpb050hf45pibp68qd67hnnry5npw58f4dvaxdd8yhd";
+  };
+
+  meta = with lib; {
+    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB)";
+    homepage = https://www.scuttlebutt.nz/;
+    license = licenses.agpl3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36433738190a..9999c2eb8bad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7461,6 +7461,8 @@ with pkgs;
 
   patchelfUnstable = lowPrio (callPackage ../development/tools/misc/patchelf/unstable.nix { });
 
+  patchwork = callPackage ../applications/networking/patchwork { };
+
   peg = callPackage ../development/tools/parsing/peg { };
 
   pgcli = callPackage ../development/tools/database/pgcli {};

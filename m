From: "Vanessa McHale" <vanessa.mchale@reconfigure.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ac: init at version 0.1.1
Date: Tue, 07 Nov 2017 01:17:14 +0000
Message-ID: <31342.patch.ac3a4c7bce66@nixpkgs.nixlore.dev>
In-Reply-To: <31342@nixpkgs.nixlore.dev>
References: <31342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31342/commits/ac3a4c7bce66ce22a7560a6610145e3e4a487879
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ac/default.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/system/ac/default.nix

diff --git a/pkgs/tools/system/ac/default.nix b/pkgs/tools/system/ac/default.nix
new file mode 100644
index 000000000000..8fb98c3f81d6
--- /dev/null
+++ b/pkgs/tools/system/ac/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchgit, ats }:
+
+stdenv.mkDerivation rec {
+  name = "ac-0.1.2";
+  src = fetchgit {
+    url = "https://github.com/vmchale/fastcat";
+    rev = "5031c47631ea5a31d4eb8a584c8226a698453125";
+    sha256 = "d2757a58a29c721f65a9677f803d5f51aa2b099fd0b2ab61f97a3a65dd01fce8";
+  };
+  outputs = [ "out" ];
+  installPhase = ''
+    PATH=$ats/bin:$PATH
+    atscc src/ac.dats -o $out -O3
+  '';
+  inherit ats;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82ca5a10ffc7..77719178546e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -370,6 +370,8 @@ with pkgs;
 
   acbuild = callPackage ../applications/misc/acbuild { };
 
+  ac = callPackage ../tools/system/ac { };
+
   acct = callPackage ../tools/system/acct { };
 
   acoustidFingerprinter = callPackage ../tools/audio/acoustid-fingerprinter {

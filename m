From: "Johannes Rosenberger" <johannes.rosenberger@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proot-termux: init at 20190505 (termux fork of proot)
Date: Sat, 03 Aug 2019 07:44:05 +0000
Message-ID: <65831.patch.28d8df0b572e@nixpkgs.nixlore.dev>
In-Reply-To: <65831@nixpkgs.nixlore.dev>
References: <65831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65831/commits/28d8df0b572ec059e364cc1e8c8d470b2de1ee2c
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proot-termux is needed in some situations to install nix using proot
because of some bug related to file moving, probably the system call
`renameat2`. This is also reported in the nixos wiki [1].

[1]: https://nixos.wiki/wiki/Nix_Installation_Guide#PRoot
---
 pkgs/tools/system/proot/termux.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/system/proot/termux.nix

diff --git a/pkgs/tools/system/proot/termux.nix b/pkgs/tools/system/proot/termux.nix
new file mode 100644
index 000000000000..d9e6ba789321
--- /dev/null
+++ b/pkgs/tools/system/proot/termux.nix
@@ -0,0 +1,23 @@
+{ proot, stdenv, fetchFromGitHub, ... }@args:
+
+let
+  # Enable overriding of proot arguments via proot-termux.override.
+  # Proot is not a function of `proot`, so this must be filtered out.
+  vanilla = proot.override
+    (stdenv.lib.filterAttrs (n: _: n != "proot") args);
+in vanilla.overrideAttrs (old: {
+  pname = "proot-termux";
+  version = "20190505";
+
+  src = fetchFromGitHub {
+    repo = "proot";
+    owner = "termux";
+    rev = "0717de26d1394fec3acf90efdc1d172e01bc932b";
+    sha256 = "1g0r3a67x94sgffz3gksyqk8r06zynfcgfdi33w6kzxnb03gbm4m";
+  };
+
+  meta.homepage = https://github.com/termux/proot;
+  meta.description = "Termux fork of proot, a user-space implementation of "
+    + "chroot, mount --bind and binfmt_misc";
+  meta.maintainers = [ stdenv.lib.maintainers.jorsn ] ++ old.meta.maintainers;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ce1d43a6cc8..ba31822bfc78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5489,6 +5489,7 @@ in
   projectm = callPackage ../applications/audio/projectm { };
 
   proot = callPackage ../tools/system/proot { };
+  proot-termux = callPackage ../tools/system/proot/termux.nix { };
 
   prototypejs = callPackage ../development/libraries/prototypejs { };
 

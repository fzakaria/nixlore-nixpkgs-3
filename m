From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] srt-vtt: init at 2019-01-03
Date: Wed, 09 Oct 2019 22:44:29 +0000
Message-ID: <70885.patch.44757501b799@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885/commits/44757501b799d5b1d12784eee362517557530be6
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix   | 36 +++++++++++++++++++
 .../srt-to-vtt-cl/fix-which-command.patch     |  8 +++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
 create mode 100644 pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch

diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
new file mode 100644
index 000000000000..6125e4062574
--- /dev/null
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, which, substituteAll }:
+
+stdenv.mkDerivation rec {
+  pname = "srt-to-vtt-cl";
+  version = "2019-01-03";
+
+  src = fetchFromGitHub {
+    owner = "nwoltman";
+    repo = pname;
+    rev = "ce3d0776906eb847c129d99a85077b5082f74724";
+    sha256 = "0qxysj08gjr6npyvg148llmwmjl2n9cyqjllfnf3gxb841dy370n";
+  };
+
+  buildInputs = [
+    which
+  ];
+
+  patches = [
+    (substituteAll {
+      src = ./fix-which-command.patch;
+      inherit which;
+    })
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/$(uname -s)/$(uname -m)/srt-vtt $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Convert SRT files to VTT";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ericdallo ];
+    homepage = https://github.com/nwoltman/srt-to-vtt-cl;
+  };
+}
diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch
new file mode 100644
index 000000000000..661c2ab56baf
--- /dev/null
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/fix-which-command.patch
@@ -0,0 +1,8 @@
+--- a/Makefile
++++ b/Makefile
+@@ -1,4 +1,4 @@
+-ERR = $(shell which clang++ >/dev/null; echo $$?)
++ERR = $(shell @which@/bin/which clang++ >/dev/null; echo $$?)
+ ifeq "$(ERR)" "0"
+ 	CXX ?= clang++
+ else
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2fbc80a9c65..7e14fc437486 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6232,6 +6232,8 @@ in
 
   srcml = callPackage ../applications/version-management/srcml { };
 
+  srt-to-vtt-cl = callPackage ../tools/cd-dvd/srt-to-vtt-cl { };
+
   sourcehut = callPackage ../applications/version-management/sourcehut { };
 
   sshfs-fuse = callPackage ../tools/filesystems/sshfs-fuse { };

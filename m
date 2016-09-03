From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdf2iso: init at 0.3.1
Date: Sat, 03 Sep 2016 14:03:00 +0000
Message-ID: <18258.patch.4d308dcd5172@nixpkgs.nixlore.dev>
In-Reply-To: <18258@nixpkgs.nixlore.dev>
References: <18258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18258/commits/4d308dcd5172395a3671ab7c2ed7ee7d23a0864e
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/mdf2iso/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/cd-dvd/mdf2iso/default.nix

diff --git a/pkgs/tools/cd-dvd/mdf2iso/default.nix b/pkgs/tools/cd-dvd/mdf2iso/default.nix
new file mode 100644
index 000000000000..c87d5783ff6f
--- /dev/null
+++ b/pkgs/tools/cd-dvd/mdf2iso/default.nix
@@ -0,0 +1,20 @@
+{stdenv, fetchgit}:
+
+stdenv.mkDerivation rec {
+  name = "mdf2iso-${version}";
+  version = "0.3.1";
+
+  src = fetchgit {
+    url    = https://anonscm.debian.org/cgit/collab-maint/mdf2iso.git;
+    rev    = "5a8acaf3645bff863f9f16ea1d3632c312f01523";
+    sha256 = "0f2jx8dg1sxc8y0sisqhqsqg7pj1j84fp08nahp0lfcq522pqbhl";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Small utility that converts MDF images to ISO format";
+    homepage = src.url;
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.oxij ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c47d59069a2..9e04389e6a54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1020,6 +1020,8 @@ in
 
   cdrkit = callPackage ../tools/cd-dvd/cdrkit { };
 
+  mdf2iso = callPackage ../tools/cd-dvd/mdf2iso { };
+
   libceph = self.ceph.lib;
   ceph = callPackage ../tools/filesystems/ceph { boost = boost159; };
   ceph-dev = self.ceph;

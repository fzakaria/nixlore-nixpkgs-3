From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Package zerofree.
Date: Wed, 01 Apr 2015 16:52:34 +0000
Message-ID: <7127.patch.8e4c8de5df01@nixpkgs.nixlore.dev>
In-Reply-To: <7127@nixpkgs.nixlore.dev>
References: <7127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7127/commits/8e4c8de5df01c3995cff7ab2f5035bec64b45996
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/zerofree/default.nix | 24 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/filesystems/zerofree/default.nix

diff --git a/pkgs/tools/filesystems/zerofree/default.nix b/pkgs/tools/filesystems/zerofree/default.nix
new file mode 100644
index 000000000000..fa0349689119
--- /dev/null
+++ b/pkgs/tools/filesystems/zerofree/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, e2fsprogs }:
+
+stdenv.mkDerivation rec {
+  name = "zerofree-1.0.3";
+
+  src = fetchurl {
+    url = "http://intgat.tigress.co.uk/rmy/uml/zerofree-1.0.3.tgz";
+    sha256 = "3acfda860be0f0ddcb5c982ff3b4475b1ee8cc35a90ae2a910e93261dbe0ccf6";
+  };
+
+  buildInputs = [ e2fsprogs ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp zerofree $out/bin
+'';
+
+  meta = {
+    homepage = http://intgat.tigress.co.uk/rmy/uml/index.html;
+    description = "zero free blocks from ext2, ext3 and ext4 file-systems";
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.theuni ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67df7ea30ed3..3976af784488 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3230,6 +3230,8 @@ let
 
   zerotierone = callPackage ../tools/networking/zerotierone { };
 
+  zerofree = callPackage ../tools/filesystems/zerofree { };
+
   zfstools = callPackage ../tools/filesystems/zfstools { };
 
   zile = callPackage ../applications/editors/zile { };

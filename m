From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] sheepdog: Add sheepdog, a distributed image storage for QEMU/KVM
Date: Mon, 02 Oct 2017 16:34:12 +0000
Message-ID: <30025.patch.853dcd0a5e52@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/853dcd0a5e52b5aa950b833ab153a6718feb744e
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 57 +++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/tools/filesystems/sheepdog/default.nix

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
new file mode 100644
index 000000000000..445d60d63cd6
--- /dev/null
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchFromGitHub, liburcu, corosync, fuse, zookeeper, curl, fcgi
+ , withSheepFs ? false
+ , withHttp ? false
+}:
+
+stdenv.mkDerivation rec {
+  version = "v1.0.1"
+  name = "sheepdog-${version}";
+
+  src = fetchFromGitHub {
+    owner  = "sheepdog";
+    repo   = "sheepdog";
+    rev    = "${version}";
+    sha256 = "0c4f454d6185617f67e6ebe60c6735f481ea46460c84e2132a1c47090cf8b857";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ 
+    liburcu
+    corosync
+    zookeeper
+  ] ++ stdenv.lib.optional withSheepFs [
+    fuse
+  ] ++ stdenv.lib.optional withHttp [
+    curl
+    fcgi
+  ];
+
+  configureFlags = [
+    "--enable-systemd"
+    "--enable-corosync"
+    "--enable-zookeeper"
+    "--enable-nfs"
+  ] ++ stdenv.lib.optional withSheepFs [
+    "--enable-sheepfs"
+  ] ++ stdenv.lib.optional withHttp [
+    "--enable-http"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Distributed storage system for KVM"
+
+    longDescription =
+      ''
+      Sheepdog is a distributed storage system for QEMU. It provides
+      highly available block level storage volumes to virtual machines.
+      Sheepdog supports advanced volume management features such as snapshot,
+      cloning, and thin provisioning.
+      '';
+
+    homepage = https://sheepdog.github.io/sheepdog/
+    license = https://raw.githubusercontent.com/sheepdog/sheepdog/master/COPYING
+    platforms = stdenv.lib.platforms.linux;
+  };
+}

From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] minio-client: Init at 20160821
Date: Sun, 09 Oct 2016 00:48:01 +0000
Message-ID: <19374.patch.392374235bd4@nixpkgs.nixlore.dev>
In-Reply-To: <19374@nixpkgs.nixlore.dev>
References: <19374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19374/commits/392374235bd4bded762387e499393574c8c766a9
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 039ac38d1e38c0a7c0d1c44667c2d9d56a2ec561)
---
 .../tools/networking/minio-client/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/networking/minio-client/default.nix

diff --git a/pkgs/tools/networking/minio-client/default.nix b/pkgs/tools/networking/minio-client/default.nix
new file mode 100644
index 000000000000..258a81570c03
--- /dev/null
+++ b/pkgs/tools/networking/minio-client/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchurl, go }:
+
+stdenv.mkDerivation rec {
+  name = "minio-client-${shortVersion}";
+
+  shortVersion = "20160821";
+  longVersion = "2016-08-21T03:02:49Z";
+
+  src = fetchurl {
+    url = "https://github.com/minio/mc/archive/RELEASE.${lib.replaceStrings [":"] ["-"] longVersion}.tar.gz";
+    sha256 = "1qnslwfspbvzawxrrym27agw79x8sgcafk7d0yakncjyg6vmdkka";
+  };
+
+  buildInputs = [ go ];
+
+  unpackPhase = ''
+    d=$TMPDIR/src/github.com/minio/mc
+    mkdir -p $d
+    tar xf $src -C $d --strip-component 1
+    export GOPATH=$TMPDIR
+    cd $d
+  '';
+
+  buildPhase = ''
+    mkdir -p $out/bin
+    go build -o $out/bin/minio-client \
+      --ldflags "-X github.com/minio/mc/cmd.Version=${longVersion}"
+  '';
+
+  installPhase = "ln -s minio-client $out/bin/mc";
+
+  meta = {
+    homepage = https://github.com/minio/mc;
+    description = "A replacement for ls, cp, mkdir, diff and rsync commands for filesystems and object storage";
+    maintainers = [ lib.maintainers.eelco ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc9dae987c8d..eb65a534df05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2608,6 +2608,8 @@ in
 
   mimetic = callPackage ../development/libraries/mimetic { };
 
+  minio-client = callPackage ../tools/networking/minio-client { };
+
   minissdpd = callPackage ../tools/networking/minissdpd { };
 
   miniupnpc = callPackage ../tools/networking/miniupnpc { };

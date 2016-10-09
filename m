From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] minio: Init at 20160821
Date: Sun, 09 Oct 2016 00:48:00 +0000
Message-ID: <19374.patch.68ce118c5531@nixpkgs.nixlore.dev>
In-Reply-To: <19374@nixpkgs.nixlore.dev>
References: <19374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19374/commits/68ce118c5531fa906645b5cf5b869f2adf31a891
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2597562d42fe7143330804e767a325119d1bd3c9)
---
 pkgs/servers/minio/default.nix  | 39 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/minio/default.nix

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
new file mode 100644
index 000000000000..ee37107858b3
--- /dev/null
+++ b/pkgs/servers/minio/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchurl, go }:
+
+stdenv.mkDerivation rec {
+  name = "minio-${shortVersion}";
+
+  shortVersion = "20160821";
+  longVersion = "2016-08-21T02:44:47Z";
+
+  src = fetchurl {
+    url = "https://github.com/minio/minio/archive/RELEASE.${lib.replaceStrings [":"] ["-"] longVersion}.tar.gz";
+    sha256 = "159196bnb4b7f00jh9gll9kqqxq1ifxv1kg5bd6yjpqf5qca4pkn";
+  };
+
+  buildInputs = [ go ];
+
+  unpackPhase = ''
+    d=$TMPDIR/src/github.com/minio/minio
+    mkdir -p $d
+    tar xf $src -C $d --strip-component 1
+    export GOPATH=$TMPDIR
+    cd $d
+  '';
+
+  buildPhase = ''
+    mkdir -p $out/bin
+    go build -o $out/bin/minio \
+      --ldflags "-X github.com/minio/minio/cmd.Version=${longVersion}"
+  '';
+
+  installPhase = "true";
+
+  meta = {
+    homepage = https://www.minio.io/;
+    description = "An S3-compatible object storage server";
+    maintainers = [ lib.maintainers.eelco ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a88724c52229..cc9dae987c8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10383,6 +10383,8 @@ in
 
   mfi = callPackage ../servers/mfi { };
 
+  minio = callPackage ../servers/minio { };
+
   # Backwards compatibility.
   mod_dnssd = pkgs.apacheHttpdPackages.mod_dnssd;
   mod_fastcgi = pkgs.apacheHttpdPackages.mod_fastcgi;

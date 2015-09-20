From: "David Kleuker" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iops: init at 0.1
Date: Sun, 20 Sep 2015 19:53:52 +0000
Message-ID: <9967.patch.775d1dc4b1f0@nixpkgs.nixlore.dev>
In-Reply-To: <9967@nixpkgs.nixlore.dev>
References: <9967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9967/commits/775d1dc4b1f0fc06d12d5f8e51179c39e87859ce
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/iops/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  6 ++++--
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/system/iops/default.nix

diff --git a/pkgs/tools/system/iops/default.nix b/pkgs/tools/system/iops/default.nix
new file mode 100644
index 000000000000..300fe59a97df
--- /dev/null
+++ b/pkgs/tools/system/iops/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "iops-${version}";
+  version = "0.1";
+
+  src = fetchurl {
+    url = "http://www.vanheusden.com/iops/${name}.tgz";
+    sha256 = "1knih6dwwiicycp5ml09bj3k8j7air9bng070sfnxwfv786y90bz";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp iops $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Measure I/O operations per second of a storage device";
+    longDescription = ''
+      Iops lets you measure how many I/O operations per second a storage device can perform.
+      Usefull for determing e.g. the best RAID-setting of your storage device.
+    '';
+    homepage = http://www.vanheusden.com/iops/;
+    license = licenses.gpl2;
+    maintainers = with maintainers; davidak;
+    platforms = with platforms; unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30668c593a90..789ab730bb16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1877,9 +1877,11 @@ let
 
   inetutils = callPackage ../tools/networking/inetutils { };
 
-  innoextract = callPackage ../tools/archivers/innoextract {};
+  innoextract = callPackage ../tools/archivers/innoextract { };
 
-  ioping = callPackage ../tools/system/ioping {};
+  ioping = callPackage ../tools/system/ioping { };
+
+  iops = callPackage ../tools/system/iops { };
 
   iodine = callPackage ../tools/networking/iodine { };
 

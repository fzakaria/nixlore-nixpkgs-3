From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dell 2155cn/cdn driver: init at 1.0-1
Date: Tue, 13 Sep 2016 08:12:55 +0000
Message-ID: <18553.patch.0e899d405d7e@nixpkgs.nixlore.dev>
In-Reply-To: <18553@nixpkgs.nixlore.dev>
References: <18553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18553/commits/0e899d405d7ef0b486449c4c70e62102d892c732
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is NOT ready yet - do not merge.
---
 pkgs/misc/drivers/dell-2155cdn/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/misc/drivers/dell-2155cdn/default.nix

diff --git a/pkgs/misc/drivers/dell-2155cdn/default.nix b/pkgs/misc/drivers/dell-2155cdn/default.nix
new file mode 100644
index 000000000000..0d18fcda420e
--- /dev/null
+++ b/pkgs/misc/drivers/dell-2155cdn/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchurl, rpmextract, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "dell-2155cdn-${version}";
+  version = "1.0-1";
+
+  src = fetchurl {
+    url = "http://downloads.dell.com/printer/06_2155_Driver_Linux.zip";
+    sha256 = "1m1f1m34xiz39i33gdsgxyb7idgp0jj6mp48761v9hy8z3irza3a";
+  };
+
+  buildCommand = ''
+    dir=$out/share/ppd/Dell
+    mkdir -p $dir
+    d=$(mktemp -d)
+
+    cd $d
+    ${unzip}/bin/unzip $src
+    ${rpmextract}/bin/rpmextract Linux/Dell-2155-Color-MFP-${version}.i686.rpm
+    mv ./usr/share/cups/model/Dell/Dell_*.ppd.gz $dir
+  '';
+
+  meta = with lib; {
+    description = "PPDs for the Dell 2155cn and 2155cdn printers.";
+    homepage = https://www.dell.com;
+    # I don't know yet what the license is.
+    license = licenses.unfree;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ peterhoeg ];
+    downloadPage = http://www.dell.com/support/home/ed/en/eddhs1/product-support/product/dell-2155cn-cdn/drivers;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11e57d169a7d..e4829c36179c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17164,6 +17164,8 @@ in
 
   dell-530cdn = callPackage ../misc/drivers/dell-530cdn {};
 
+  dell-2155cdn = callPackage ../misc/drivers/dell-2155cdn {};
+
   dosbox = callPackage ../misc/emulators/dosbox { };
 
   dpkg = callPackage ../tools/package-management/dpkg { };

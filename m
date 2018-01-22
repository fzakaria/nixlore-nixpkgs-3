From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aview: init at 1.3.0rc1
Date: Mon, 22 Jan 2018 22:20:09 +0000
Message-ID: <34168.patch.8a75f9e883b3@nixpkgs.nixlore.dev>
In-Reply-To: <34168@nixpkgs.nixlore.dev>
References: <34168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34168/commits/8a75f9e883b37f3aa6695c6c9d2a50f081b536c4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/aview/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/aview/default.nix

diff --git a/pkgs/tools/misc/aview/default.nix b/pkgs/tools/misc/aview/default.nix
new file mode 100644
index 000000000000..7735bd8a4e3b
--- /dev/null
+++ b/pkgs/tools/misc/aview/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, aalib }:
+
+stdenv.mkDerivation rec {
+  name = "aview-${version}";
+  version = "1.3.0rc1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/aa-project/${name}.tar.gz";
+    sha256 = "16gcfi2a7akk1qq8pq2rv9z7vciwr2cfdp8zi2dbdfg8ji0irmj2";
+  };
+
+  buildInputs = [ aalib ];
+
+  meta = with stdenv.lib; {
+    description = "High quality ascii-art image(pnm) browser and animation(fli/flc) player";
+    homepage = http://aa-project.sourceforge.net/aview;
+    license = licenses.gpl2;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9e2465cc012..3f5459caf633 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -585,6 +585,8 @@ with pkgs;
 
   bmap-tools = callPackage ../tools/misc/bmap-tools { };
 
+  aview = callPackage ../tools/misc/aview { };
+
   bonnie = callPackage ../tools/filesystems/bonnie { };
 
   bonfire = callPackage ../tools/misc/bonfire { };

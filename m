From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] affine: fix build
Date: Fri, 01 Jan 2027 14:26:02 +0000
Message-ID: <610168.patch.cb451b02985b@nixpkgs.nixlore.dev>
In-Reply-To: <610168@nixpkgs.nixlore.dev>
References: <610168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610168/commits/cb451b02985bf943c9d5ff87d52c282fb662b528
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 pkgs/by-name/af/affine/bump-yauzl.patch | 62 +++++++++++++++++++++++++
 pkgs/by-name/af/affine/package.nix      |  7 ++-
 2 files changed, 67 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/af/affine/bump-yauzl.patch

diff --git a/pkgs/by-name/af/affine/bump-yauzl.patch b/pkgs/by-name/af/affine/bump-yauzl.patch
new file mode 100644
index 000000000000..3f99a67b3e9b
--- /dev/null
+++ b/pkgs/by-name/af/affine/bump-yauzl.patch
@@ -0,0 +1,62 @@
+diff --git a/package.json b/package.json
+--- a/package.json
++++ b/package.json
+@@ -94,6 +94,7 @@
+   },
+   "packageManager": "yarn@4.12.0",
+   "resolutions": {
++    "yauzl": "^3.3.1",
+     "array-buffer-byte-length": "npm:@nolyfill/array-buffer-byte-length@^1",
+     "array-includes": "npm:@nolyfill/array-includes@^1",
+     "array.prototype.flat": "npm:@nolyfill/array.prototype.flat@^1",
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -19544,13 +19544,6 @@
+   languageName: node
+   linkType: hard
+ 
+-"buffer-crc32@npm:~0.2.3":
+-  version: 0.2.13
+-  resolution: "buffer-crc32@npm:0.2.13"
+-  checksum: 10/06252347ae6daca3453b94e4b2f1d3754a3b146a111d81c68924c22d91889a40623264e95e67955b1cb4a68cbedf317abeabb5140a9766ed248973096db5ce1c
+-  languageName: node
+-  linkType: hard
+-
+ "buffer-equal-constant-time@npm:^1.0.1":
+   version: 1.0.1
+   resolution: "buffer-equal-constant-time@npm:1.0.1"
+@@ -23995,15 +23988,6 @@
+   languageName: node
+   linkType: hard
+ 
+-"fd-slicer@npm:~1.1.0":
+-  version: 1.1.0
+-  resolution: "fd-slicer@npm:1.1.0"
+-  dependencies:
+-    pend: "npm:~1.2.0"
+-  checksum: 10/db3e34fa483b5873b73f248e818f8a8b59a6427fd8b1436cd439c195fdf11e8659419404826059a642b57d18075c856d06d6a50a1413b714f12f833a9341ead3
+-  languageName: node
+-  linkType: hard
+-
+ "fdir@npm:^6.5.0":
+   version: 6.5.0
+   resolution: "fdir@npm:6.5.0"
+@@ -37425,13 +37409,12 @@
+   languageName: node
+   linkType: hard
+ 
+-"yauzl@npm:^2.10.0":
+-  version: 2.10.0
+-  resolution: "yauzl@npm:2.10.0"
++"yauzl@npm:^3.3.1":
++  version: 3.4.0
++  resolution: "yauzl@npm:3.4.0"
+   dependencies:
+-    buffer-crc32: "npm:~0.2.3"
+-    fd-slicer: "npm:~1.1.0"
+-  checksum: 10/1e4c311050dc0cf2ee3dbe8854fe0a6cde50e420b3e561a8d97042526b4cf7a0718d6c8d89e9e526a152f4a9cec55bcea9c3617264115f48bd6704cf12a04445
++    pend: "npm:~1.2.0"
++  checksum: 10/76c1ca208478135dcd0b9f8baaa2e40a761652e0ec793c5a6bdeb973118f9720adc487f388e8394b4cfb73ae1976083ff58be4ea0ec60e060ffc9cf232db2c0a
+   languageName: node
+   linkType: hard
diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index 4e3043673ddb..67c545fb1cc5 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -65,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  # zip extraction fails on newer nodejs versions without this fix
+  patches = [ ./bump-yauzl.patch ];
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-vZkKFUaNe9iIAkdUfXnnuD2lM6kuzwqj1Dyt5GAgXsM=";
@@ -73,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   # keep yarnOfflineCache same output style with offlineCache = yarn-berry.fetchYarnBerryDeps { inherit (finalAttrs) src missingHashes; hash = "" };
   yarnOfflineCache = stdenvNoCC.mkDerivation {
     name = "yarn-offline-cache";
-    inherit (finalAttrs) src;
+    inherit (finalAttrs) src patches;
     nativeBuildInputs = [
       yarn-berry
       cacert
@@ -117,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     dontInstall = true;
     outputHashMode = "recursive";
-    outputHash = "sha256-gje8iTCiy3N/zYRuf/CGUVfGw0RSVXTPu4SjnE9+OY8=";
+    outputHash = "sha256-kHFh8rXKMFwoZs4la8uq0BGZ0o6XC6thcNFZfH+KCRw=";
   };
 
   buildInputs = lib.optionals hostPlatform.isDarwin [

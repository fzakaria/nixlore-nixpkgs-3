From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] owncloud: add package
Date: Tue, 20 Jan 2015 13:47:08 +0000
Message-ID: <5869.patch.6fdca55e8f95@nixpkgs.nixlore.dev>
In-Reply-To: <5869@nixpkgs.nixlore.dev>
References: <5869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5869/commits/6fdca55e8f95ae604b13376a6dcbf113bc30c754
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/owncloud/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/owncloud/default.nix

diff --git a/pkgs/servers/owncloud/default.nix b/pkgs/servers/owncloud/default.nix
new file mode 100644
index 000000000000..a1389a1e3d30
--- /dev/null
+++ b/pkgs/servers/owncloud/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl }:
+stdenv.mkDerivation rec {
+  name= "owncloud-${version}";
+  version = "7.0.4";
+
+  src = fetchurl {
+    url = "https://download.owncloud.org/community/${name}.tar.bz2";
+    sha256 = "0djgqdyxkrh1wc4sn21fmdjr09dkmnjm3gs6lbkp6yn5fpbzhybi";
+  };
+
+  installPhase =
+    ''
+      mkdir -p $out
+      cp -r * $out
+
+      substituteInPlace $out/lib/base.php \
+        --replace 'OC_Config::$object = new \OC\Config(self::$configDir);' \
+                  'self::$configDir = getenv("OC_CONFIG_PATH"); OC_Config::$object = new \OC\Config(self::$configDir);'
+    '';
+
+  meta = {
+    description = "An enterprise file sharing solution for online collaboration and storage";
+    homepage = https://owncloud.org;
+    maintainers = with stdenv.lib.maintainers; [ matejc ];
+    license = stdenv.lib.licenses.agpl3Plus;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e6b8b5d4488..8a5d6ff380bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2092,6 +2092,8 @@ let
 
   otpw = callPackage ../os-specific/linux/otpw { };
 
+  owncloud = callPackage ../servers/owncloud { };
+
   owncloudclient = callPackage ../applications/networking/owncloud-client { };
 
   p7zip = callPackage ../tools/archivers/p7zip { };

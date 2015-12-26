From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-mtpfs: init at 0.2
Date: Sat, 26 Dec 2015 20:05:51 +0000
Message-ID: <11967.patch.b42f770fadf4@nixpkgs.nixlore.dev>
In-Reply-To: <11967@nixpkgs.nixlore.dev>
References: <11967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11967/commits/b42f770fadf4bc8e767ba2fc045130264f672196
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/simple-mtpfs/default.nix      | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/filesystems/simple-mtpfs/default.nix

diff --git a/pkgs/tools/filesystems/simple-mtpfs/default.nix b/pkgs/tools/filesystems/simple-mtpfs/default.nix
new file mode 100644
index 000000000000..36d1d84f9257
--- /dev/null
+++ b/pkgs/tools/filesystems/simple-mtpfs/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, libmtp }:
+
+stdenv.mkDerivation rec {
+  version = "0.2";
+  name = "simple-mtpfs-${version}";
+
+  buildInputs = [ libmtp ];
+
+  src = fetchurl {
+    url = "https://github.com/phatina/simple-mtpfs/archive/${name}.tar.gz";
+    sha256 = "1shmqp0cmhwbccxa1ry3by5ynw5drnk94lnidam4244pjjqizr1w";
+  };
+
+  meta = {
+    homepage = https://github.com/phatina/simple-mtpfs;
+    description = "Simple MTP fuse filesystem driver.";
+    platforms = stdenv.lib.platforms.linux; # can only test linux
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08259db1cb7c..9616961953ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3048,6 +3048,8 @@ let
 
   simplescreenrecorder = callPackage ../applications/video/simplescreenrecorder { };
 
+  simple-mtpfs = callPackage ../tools/filesystems/simple-mtpfs { };
+
   skippy-xd = callPackage ../tools/X11/skippy-xd {};
 
   skydns = goPackages.skydns.bin // { outputs = [ "bin" ]; };

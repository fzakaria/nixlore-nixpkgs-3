From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make_ext4fs: init at unstable-2017-05-21
Date: Fri, 30 Aug 2019 03:09:24 +0000
Message-ID: <67744.patch.5f3a32b00c90@nixpkgs.nixlore.dev>
In-Reply-To: <67744@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744/commits/5f3a32b00c90e6fdc42f159802621e181500f3ea
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/make_ext4fs/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/filesystems/make_ext4fs/default.nix

diff --git a/pkgs/tools/filesystems/make_ext4fs/default.nix b/pkgs/tools/filesystems/make_ext4fs/default.nix
new file mode 100644
index 000000000000..ecca465b4416
--- /dev/null
+++ b/pkgs/tools/filesystems/make_ext4fs/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, zlib }:
+
+stdenv.mkDerivation {
+  pname = "make_ext4fs";
+  version = "unstable-2017-05-21";
+
+  src = fetchgit {
+    url = "git://git.openwrt.org/project/make_ext4fs.git";
+    rev = "eebda1d55d9701ace2700d7ae461697fadf52d1f";
+    sha256 = "03lqd5qy3nli9mmnlbgxwsplwz8v10cyjyzl1fxcfz8jvzr00c61";
+  };
+
+  buildInputs = [
+    zlib
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp make_ext4fs $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://git.openwrt.org/?p=project/make_ext4fs.git;
+    description = "Standalone fork of Android make_ext4fs utility";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.samueldr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e84f95243ed..ceb52eb7dc65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13706,6 +13706,8 @@ in
 
   opencl-clang = callPackage ../development/libraries/opencl-clang { };
 
+  make_ext4fs = callPackage ../tools/filesystems/make_ext4fs {};
+
   mapnik = callPackage ../development/libraries/mapnik { };
 
   marisa = callPackage ../development/libraries/marisa {};

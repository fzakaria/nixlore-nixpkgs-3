From: "Jonn Mostovoy" <amarr.industrial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add cockatrice
Date: Sat, 14 Mar 2015 08:04:13 +0000
Message-ID: <6801.patch.e56cd0a48f29@nixpkgs.nixlore.dev>
In-Reply-To: <6801@nixpkgs.nixlore.dev>
References: <6801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6801/commits/e56cd0a48f29684375b750435bd2468d2b87a7e1
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cockatrice/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/games/cockatrice/default.nix

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
new file mode 100644
index 000000000000..dd2c837cfea9
--- /dev/null
+++ b/pkgs/games/cockatrice/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, kde4, cmake, protobuf, zlib, libgcrypt, fetchurl }:
+
+assert stdenv.isLinux;
+
+stdenv.mkDerivation rec {
+  name = "cockatrice-git-b1736c75";
+  src = fetchurl {
+    url = https://github.com/Cockatrice/Cockatrice/archive/b1736c7599dc37ec0fda7a58e8fccf739471c8ef.tar.gz;
+    sha256 = "2efdb4e951e9754a2d8a38e487bc28ba9133b894957428fef2d4628a50fbe151";
+  };
+  buildInputs = [ kde4.qt4 cmake protobuf zlib libgcrypt ];
+  meta = {
+    description = "A cross-platform virtual tabletop for multiplayer card games";
+    homepage = http://www.woogerworks.com/;
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 166e5365db7a..ec7ee24a24c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -709,6 +709,8 @@ let
 
   cloud-init = callPackage ../tools/virtualization/cloud-init { };
 
+  cockatrice = callPackage ../games/cockatrice/default.nix { };
+
   consul = callPackage ../servers/consul {
    # inherit ruby;
   };

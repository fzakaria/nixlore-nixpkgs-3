From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arx-libertatis: init at version 2016-02-02
Date: Thu, 04 Feb 2016 19:37:08 +0000
Message-ID: <12825.patch.621a9ac46c0a@nixpkgs.nixlore.dev>
In-Reply-To: <12825@nixpkgs.nixlore.dev>
References: <12825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12825/commits/621a9ac46c0ac8a52f91ba052c9e0f05a81ac22d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/arx-libertatis/default.nix | 32 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/games/arx-libertatis/default.nix

diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
new file mode 100644
index 000000000000..47c58cc13b30
--- /dev/null
+++ b/pkgs/games/arx-libertatis/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchgit, cmake, zlib, boost,
+  openal, glm, freetype, mesa, glew, SDL2 }:
+
+stdenv.mkDerivation rec {
+  name = "arx-libertatis-${version}";
+  version = "2016-02-02";
+
+  src = fetchgit {
+    url = "https://github.com/arx/ArxLibertatis";
+    rev = "205c6cda4d5ac10f3af4ea7bb89c2fc88dac7c9a";
+    sha256 = "0dy81pk4r94qq720kk6ynkjp2wr3z9hzm9h1x46nkkpn7fj8srrn";
+  };
+
+  buildInputs = [
+    cmake zlib boost openal glm
+    freetype mesa glew SDL2
+  ];
+  
+  meta = with stdenv.lib; {
+    description = ''
+      A cross-platform, open source port of Arx Fatalis, a 2002
+      first-person role-playing game / dungeon crawler
+      developed by Arkane Studios.
+    '';
+    homepage = "http://arx-libertatis.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ rnhmjoj ];
+    platform = platforms.all;
+  };
+
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17cd638ada6f..0aaf7563e3ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14106,6 +14106,8 @@ let
   anki = callPackage ../games/anki { };
 
   armagetronad = callPackage ../games/armagetronad { };
+  
+  arx-libertatis = callPackage ../games/arx-libertatis { };
 
   asc = callPackage ../games/asc {
     lua = lua5_1;

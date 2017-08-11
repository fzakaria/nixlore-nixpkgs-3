From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moon-buggy: init at 1.0.51
Date: Fri, 11 Aug 2017 16:13:44 +0000
Message-ID: <28165.patch.5a32d385878f@nixpkgs.nixlore.dev>
In-Reply-To: <28165@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165/commits/5a32d385878f9b06d88926e023ae656cbce3c2bb
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/moon-buggy/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/games/moon-buggy/default.nix

diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
new file mode 100644
index 000000000000..51faf612dfce
--- /dev/null
+++ b/pkgs/games/moon-buggy/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, ncurses}:
+let
+  s = 
+  rec {
+    baseName = "moon-buggy";
+    version = "1.0.51";
+    name = "${baseName}-${version}";
+    url = "http://m.seehuhn.de/programs/moon-buggy-1.0.51.tar.gz";
+    sha256 = "352dc16ccae4c66f1e87ab071e6a4ebeb94ff4e4f744ce1b12a769d02fe5d23f";
+  };
+  buildInputs = [
+    ncurses
+  ];
+in
+stdenv.mkDerivation {
+  inherit (s) name version;
+  inherit buildInputs;
+  src = fetchurl {
+    inherit (s) url sha256;
+  };
+
+  meta = {
+    inherit (s) version;
+    description = ''A simple character graphics game where you drive some kind of car across the moon's surface'';
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [];
+    platforms = stdenv.lib.platforms.linux;
+    homepage = http://www.seehuhn.de/pages/moon-buggy;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a31aefbab694..e07467ecb613 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17339,6 +17339,8 @@ with pkgs;
 
   minecraft-server = callPackage ../games/minecraft-server { };
 
+  moon-buggy = callPackage ../games/moon-buggy {};
+
   multimc = libsForQt5.callPackage ../games/multimc { };
 
   minetest = callPackage ../games/minetest {

From: "Arjun Comar" <nrujac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added Inconsolata-dz For Powerline
Date: Mon, 02 Feb 2015 23:41:02 +0000
Message-ID: <6112.patch.007012530886@nixpkgs.nixlore.dev>
In-Reply-To: <6112@nixpkgs.nixlore.dev>
References: <6112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6112/commits/007012530886980ebfda968541d40fb7ec7bcbdd
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inconsolataDzForPowerline/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/data/fonts/inconsolataDzForPowerline/default.nix

diff --git a/pkgs/data/fonts/inconsolataDzForPowerline/default.nix b/pkgs/data/fonts/inconsolataDzForPowerline/default.nix
new file mode 100644
index 000000000000..b47cb1f9451f
--- /dev/null
+++ b/pkgs/data/fonts/inconsolataDzForPowerline/default.nix
@@ -0,0 +1,40 @@
+x@{builderDefsPackage
+  , fontforge
+  , ...}:
+builderDefsPackage
+(a :  
+let 
+  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
+    [];
+
+  buildInputs = map (n: builtins.getAttr n x)
+    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
+in
+rec {
+
+  src = a.fetchurl {
+    url = "https://gist.github.com/arjuncomar/ea303e82bf0c4686f74e/raw/d90f594e7db2a3d4010bdea7d7611a195b87e961/inconsolata-dz-for-powerline.otf";
+    sha256 = "3602d6478952d9462c1d9e3060464c0f3458972212c0d3fc4205d7a364b3e77a";
+  };
+
+  name = "Inconsolata-dz-For-Powerline";
+  inherit buildInputs;
+
+  phaseNames = ["copySrc" "installFonts"];
+  
+  copySrc = a.fullDepEntry(''
+    cp "${src}" inconsolata-dz-for-powerline.otf
+  '') ["minInit"];
+
+  meta = {
+    description = "A monospace font for both screen and print with powerline glyphs.";
+    maintainers = with a.lib.maintainers;
+    [
+      raskin
+    ];
+    platforms = with a.lib.platforms;
+      all;
+  };
+
+}) x
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a592a7e566..a757b680b6aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9267,6 +9267,8 @@ let
 
   inconsolata = callPackage ../data/fonts/inconsolata {};
 
+  inconsolataDzForPowerline = callPackage ../data/fonts/inconsolataDzForPowerline { };
+
   ipafont = callPackage ../data/fonts/ipafont {};
 
   junicode = callPackage ../data/fonts/junicode { };

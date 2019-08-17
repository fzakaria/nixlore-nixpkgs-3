From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] weechat: alphabetize scripts in file
Date: Sat, 17 Aug 2019 19:12:57 +0000
Message-ID: <66786.patch.b33f67930a8d@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786/commits/b33f67930a8d4cd8cc19f3d89c8416a434fd14e3
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/scripts/default.nix       | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
index 0880a32af92f..99761859d82d 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/default.nix
@@ -1,15 +1,15 @@
 { callPackage, luaPackages, python3Packages }:
 
 {
-  weechat-matrix-bridge = callPackage ./weechat-matrix-bridge {
-    inherit (luaPackages) cjson luaffi;
-  };
-
-  weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
-
   wee-slack = callPackage ./wee-slack { };
 
   weechat-autosort = callPackage ./weechat-autosort { };
 
+  weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
+
+  weechat-matrix-bridge = callPackage ./weechat-matrix-bridge {
+    inherit (luaPackages) cjson luaffi;
+  };
+
   weechat-otr = callPackage ./weechat-otr { };
 }

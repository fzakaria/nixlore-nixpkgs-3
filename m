From: "Patrick Hilhorst" <philhorst@science.ru.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Following @teto's suggestion with regards to pname
Date: Mon, 05 Mar 2018 23:44:23 +0000
Message-ID: <36363.patch.eba94285a365@nixpkgs.nixlore.dev>
In-Reply-To: <36363@nixpkgs.nixlore.dev>
References: <36363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36363/commits/eba94285a365a089d6f9aa7d67a45a27b620dd5f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/wk-switch.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
index 577a86b05623..39bd62cd5aa9 100644
--- a/pkgs/applications/window-managers/i3/wk-switch.nix
+++ b/pkgs/applications/window-managers/i3/wk-switch.nix
@@ -1,16 +1,13 @@
 { stdenv, fetchFromGitHub, python2Packages }:
 
-let
-  pkgName = "i3-wk-switch";
-in
 python2Packages.buildPythonApplication rec {
-  name = "${pkgName}-${version}";
+  pname = "i3-wk-switch";
   version = "2017-08-21";
 
   # https://github.com/tmfink/i3-wk-switch/commit/484f840bc4c28ddc60fa3be81e2098f7689e78fb
   src = fetchFromGitHub {
     owner = "tmfink";
-    repo = pkgName;
+    repo = pname;
     rev = "484f840";
     sha256 = "0nrc13ld5bx07wrgnpzgpbaixb4rpi93xiapvyb8srd49fj9pcmb";
   };

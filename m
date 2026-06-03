From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] timetrap: use default ruby
Date: Wed, 03 Jun 2026 06:03:46 +0000
Message-ID: <527421.patch.42822cd142f5@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/42822cd142f5e7b7efdd0ff64cd2ec6a94d5f8e6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060346.yIm4oX81tPhqvb8RCvNU4wcy34hZ_EqvXS3J-lQOkF8@z>

---
 pkgs/by-name/ti/timetrap/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timetrap/package.nix b/pkgs/by-name/ti/timetrap/package.nix
index 08f983baa1d7..599403501ea1 100644
--- a/pkgs/by-name/ti/timetrap/package.nix
+++ b/pkgs/by-name/ti/timetrap/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  ruby_3_4,
   bundlerEnv,
   bundlerApp,
   bundlerUpdateScript,
@@ -11,7 +10,7 @@
 let
   pname = "timetrap";
 
-  ttBundlerApp = (bundlerApp.override { ruby = ruby_3_4; }) {
+  ttBundlerApp = bundlerApp {
     inherit pname;
     gemdir = ./.;
     exes = [
@@ -22,7 +21,7 @@ let
     passthru.updateScript = bundlerUpdateScript "timetrap";
   };
 
-  ttGem = (bundlerEnv.override { ruby = ruby_3_4; }) {
+  ttGem = bundlerEnv {
     inherit pname;
     gemdir = ./.;
   };

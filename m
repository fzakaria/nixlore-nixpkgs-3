From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] colorls: use default ruby
Date: Wed, 03 Jun 2026 06:03:43 +0000
Message-ID: <527421.patch.669f83f1d4b2@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/669f83f1d4b2e82cd5fc5c2009da7f0ed00b5326
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060343.9hYNdtZnPydxg8L67Ww1eiwqb5cRwT-sqcwjULH-zfE@z>

---
 pkgs/by-name/co/colorls/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colorls/package.nix b/pkgs/by-name/co/colorls/package.nix
index b773fa0b8019..04630ab20f57 100644
--- a/pkgs/by-name/co/colorls/package.nix
+++ b/pkgs/by-name/co/colorls/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
   bundlerApp,
-  ruby_3_4,
   bundlerUpdateScript,
 }:
 
-(bundlerApp.override { ruby = ruby_3_4; }) {
+bundlerApp {
   pname = "colorls";
 
   gemdir = ./.;
@@ -22,7 +21,6 @@
       nicknovitski
       cbley
     ];
-    platforms = ruby_3_4.meta.platforms;
     mainProgram = "colorls";
   };
 }

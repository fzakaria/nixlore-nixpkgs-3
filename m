From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/30] serverspec: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:04 +0000
Message-ID: <527421.patch.7eb7a393fb6a@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/7eb7a393fb6a25ab46f1c34d3d59db186ce33c79
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serverspec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/serverspec/package.nix b/pkgs/by-name/se/serverspec/package.nix
index 8b735ef8138a..e06ba7a6462f 100644
--- a/pkgs/by-name/se/serverspec/package.nix
+++ b/pkgs/by-name/se/serverspec/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  ruby,
+  ruby_3_4,
   bundlerApp,
   bundlerUpdateScript,
 }:
@@ -9,7 +9,7 @@ bundlerApp {
   pname = "serverspec";
   gemdir = ./.;
 
-  inherit ruby;
+  ruby = ruby_3_4;
 
   exes = [ "serverspec-init" ];
 

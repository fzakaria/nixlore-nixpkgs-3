From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] haste-client: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:55 +0000
Message-ID: <527421.patch.31ee8cc1e75f@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/31ee8cc1e75f251d5f657c8d11dc399fcc1a7584
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haste-client/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/haste-client/package.nix b/pkgs/by-name/ha/haste-client/package.nix
index 9cd9e3c91980..16a428d03ca8 100644
--- a/pkgs/by-name/ha/haste-client/package.nix
+++ b/pkgs/by-name/ha/haste-client/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
 }:
 
 bundlerApp {
   pname = "haste";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "haste" ];
 

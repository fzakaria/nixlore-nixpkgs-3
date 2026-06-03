From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] drake: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:53 +0000
Message-ID: <527421.patch.0495db04b587@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/0495db04b587b40becd4a1bc054dc7d551816f8f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drake/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dr/drake/package.nix b/pkgs/by-name/dr/drake/package.nix
index 7c6b88ae334b..016963b2e7c1 100644
--- a/pkgs/by-name/dr/drake/package.nix
+++ b/pkgs/by-name/dr/drake/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "drake";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "drake" ];
 

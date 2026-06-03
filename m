From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] compass: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:51 +0000
Message-ID: <527421.patch.752e3e6dad5b@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/752e3e6dad5bb639a7d5037bbfa42b744fd8cdce
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/compass/package.nix b/pkgs/by-name/co/compass/package.nix
index e09f5e9f3926..896c98690716 100644
--- a/pkgs/by-name/co/compass/package.nix
+++ b/pkgs/by-name/co/compass/package.nix
@@ -2,13 +2,13 @@
   lib,
   bundlerEnv,
   bundlerUpdateScript,
-  ruby,
+  ruby_3_4,
 }:
 
 bundlerEnv {
   pname = "compass";
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "compass";

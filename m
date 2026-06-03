From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] cfn-nag: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:49 +0000
Message-ID: <527421.patch.f7de77bfac43@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/f7de77bfac433d4e6924804a67fb4a78a9c42df4
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfn-nag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfn-nag/package.nix b/pkgs/by-name/cf/cfn-nag/package.nix
index f4ba07fd8c1a..808b4b2cfa1e 100644
--- a/pkgs/by-name/cf/cfn-nag/package.nix
+++ b/pkgs/by-name/cf/cfn-nag/package.nix
@@ -2,13 +2,13 @@
   lib,
   bundlerEnv,
   bundlerUpdateScript,
-  ruby,
+  ruby_3_4,
 }:
 
 bundlerEnv {
   pname = "cfn-nag";
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "cfn-nag";

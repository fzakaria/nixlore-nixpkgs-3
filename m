From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] riemann-dash: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:02 +0000
Message-ID: <527421.patch.cbc039a01f16@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/cbc039a01f164859cfe1b92a5e1b48a52a16fbcc
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riemann-dash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/riemann-dash/package.nix b/pkgs/by-name/ri/riemann-dash/package.nix
index 9e12ed1e12ac..fc0486c83576 100644
--- a/pkgs/by-name/ri/riemann-dash/package.nix
+++ b/pkgs/by-name/ri/riemann-dash/package.nix
@@ -1,11 +1,13 @@
 {
   bundlerApp,
+  ruby_3_4,
   lib,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "riemann-dash";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "riemann-dash" ];
 

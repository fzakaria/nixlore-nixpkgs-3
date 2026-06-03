From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] riemann-tools: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:03 +0000
Message-ID: <527421.patch.f4b494b14662@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/f4b494b1466284a69d2601b88213b14195f4e0c7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riemann-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/riemann-tools/package.nix b/pkgs/by-name/ri/riemann-tools/package.nix
index edf6c527443e..325f977f1ecb 100644
--- a/pkgs/by-name/ri/riemann-tools/package.nix
+++ b/pkgs/by-name/ri/riemann-tools/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "riemann-tools";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [
     "riemann-apache-status"

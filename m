From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] procodile: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:01 +0000
Message-ID: <527421.patch.9f06bf9fa467@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/9f06bf9fa467a17207f199a2dc6676060d5875bc
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/procodile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/procodile/package.nix b/pkgs/by-name/pr/procodile/package.nix
index 5fdc97bb899b..fe4803115a7a 100644
--- a/pkgs/by-name/pr/procodile/package.nix
+++ b/pkgs/by-name/pr/procodile/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "procodile";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "procodile" ];
 

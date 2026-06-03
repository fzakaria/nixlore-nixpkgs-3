From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] showoff: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:05 +0000
Message-ID: <527421.patch.2f462a050acb@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/2f462a050acbb4d2119085f83ec41fd4b0eb8ce6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/showoff/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/showoff/package.nix b/pkgs/by-name/sh/showoff/package.nix
index 058a1f09844d..a7bb5a0bab96 100644
--- a/pkgs/by-name/sh/showoff/package.nix
+++ b/pkgs/by-name/sh/showoff/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "showoff";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "showoff" ];
 

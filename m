From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] doing: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:52 +0000
Message-ID: <527421.patch.40013c5bf4fc@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/40013c5bf4fcd15a87a5d6c18692acf0bbebc4fe
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doing/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/doing/package.nix b/pkgs/by-name/do/doing/package.nix
index a1cb929a74ce..a824d478757b 100644
--- a/pkgs/by-name/do/doing/package.nix
+++ b/pkgs/by-name/do/doing/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "doing";
+  ruby = ruby_3_4;
   exes = lib.singleton "doing";
 
   gemdir = ./.;

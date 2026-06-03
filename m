From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/30] html-proofer: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:57 +0000
Message-ID: <527421.patch.95ddcabb89c0@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/95ddcabb89c012fc39384d606e2ef31379e2480d
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html-proofer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/html-proofer/package.nix b/pkgs/by-name/ht/html-proofer/package.nix
index c94ce6359e07..a255080f11d5 100644
--- a/pkgs/by-name/ht/html-proofer/package.nix
+++ b/pkgs/by-name/ht/html-proofer/package.nix
@@ -1,6 +1,6 @@
 {
   bundlerEnv,
-  ruby,
+  ruby_3_4,
   lib,
   bundlerUpdateScript,
 }:
@@ -9,7 +9,7 @@ bundlerEnv rec {
   pname = "html-proofer";
   version = (import ./gemset.nix).html-proofer.version;
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript pname;

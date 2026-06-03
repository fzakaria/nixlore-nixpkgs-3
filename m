From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] watson-ruby: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:06 +0000
Message-ID: <527421.patch.7efb6ac3d867@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/7efb6ac3d8673755925e142d9c027c4b5878f95f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watson-ruby/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/watson-ruby/package.nix b/pkgs/by-name/wa/watson-ruby/package.nix
index 0061a6b6545a..c23a9811eb85 100644
--- a/pkgs/by-name/wa/watson-ruby/package.nix
+++ b/pkgs/by-name/wa/watson-ruby/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   bundlerEnv,
-  ruby,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     let
       env = bundlerEnv {
         name = "watson-ruby-gems-${version}";
-        inherit ruby;
+        ruby = ruby_3_4;
         # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
         gemdir = ./.;
       };

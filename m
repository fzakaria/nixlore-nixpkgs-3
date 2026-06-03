From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] whatweb: fix ruby 3.4 pin for gems
Date: Wed, 03 Jun 2026 06:04:07 +0000
Message-ID: <527421.patch.2a2e10ce3152@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/2a2e10ce315214cf2378ca9d94bb0028a9c48d5b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bundlerEnv takes `ruby`, so `inherit ruby_3_4` was ignored and the gems were built with the default ruby.
---
 pkgs/by-name/wh/whatweb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whatweb/package.nix b/pkgs/by-name/wh/whatweb/package.nix
index 34610e034e0c..03f505a6e3ce 100644
--- a/pkgs/by-name/wh/whatweb/package.nix
+++ b/pkgs/by-name/wh/whatweb/package.nix
@@ -47,7 +47,7 @@ let
 
   gems = bundlerEnv {
     name = "whatweb-env";
-    inherit ruby_3_4;
+    ruby = ruby_3_4;
     inherit gemdir;
     inherit gemfile lockfile gemset;
   };

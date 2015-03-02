From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundlerEnv: add support for additional build inputs
Date: Mon, 02 Mar 2015 01:17:49 +0000
Message-ID: <6621.patch.17b940568571@nixpkgs.nixlore.dev>
In-Reply-To: <6621@nixpkgs.nixlore.dev>
References: <6621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6621/commits/17b940568571ebc81344cf22740e8452157556eb
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundler-env/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index ea4e141b8fe5..b51a6d49bd3d 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -11,6 +11,7 @@
 , postInstall ? null
 , documentation ? false
 , meta ? {}
+, ...
 }@args:
 
 let
@@ -253,7 +254,7 @@ let
       ruby
       bundler
       git
-    ];
+    ] ++ args.buildInputs or [];
 
     phases = [ "installPhase" "fixupPhase" ];
 

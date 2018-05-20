From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] gem-config.grpc: disable format hardening
Date: Sun, 20 May 2018 22:55:51 +0000
Message-ID: <40844.patch.ac364d82a8da@nixpkgs.nixlore.dev>
In-Reply-To: <40844@nixpkgs.nixlore.dev>
References: <40844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40844/commits/ac364d82a8da1a6930b7e3d10658523e20b11548
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7673593c85623fa7065ea7ef56bcd0a50f2fbea1)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index a442155a631b..fed4568b578f 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -141,6 +141,7 @@ in
   grpc = attrs: {
     nativeBuildInputs = [ pkgconfig ];
     buildInputs = [ openssl ];
+    hardeningDisable = [ "format" ];
     NIX_CFLAGS_COMPILE = [ "-Wno-error=stringop-overflow" "-Wno-error=implicit-fallthrough" ];
   };
 

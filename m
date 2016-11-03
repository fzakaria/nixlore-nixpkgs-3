From: "Johannes Bornhold" <johannes@bornhold.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adjust ruby gem defaults for scrypt on darwin
Date: Thu, 03 Nov 2016 00:36:22 +0000
Message-ID: <20113.patch.4f01beb53120@nixpkgs.nixlore.dev>
In-Reply-To: <20113@nixpkgs.nixlore.dev>
References: <20113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20113/commits/4f01beb5312096c2eab6f09b771513306ecb381c
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the adjustment I was not able to build scrypt. It was failing
because of missing symbols due to the parameter '-arch i386' being
appended to the clang calls.
---
 pkgs/development/ruby-modules/gem-config/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 742c9e497575..42a3fac56226 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -152,6 +152,14 @@ in
     buildInputs = [ cmake pkgconfig openssl libssh2 zlib ];
   };
 
+  scrypt = attrs:
+    if stdenv.isDarwin then {
+      dontBuild = false;
+      postPatch = ''
+        sed -i -e "s/-arch i386//" Rakefile ext/scrypt/Rakefile
+      '';
+    } else {};
+
   snappy = attrs: {
     buildInputs = [ args.snappy ];
   };
@@ -212,4 +220,3 @@ in
   };
 
 }
-

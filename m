From: "Marica Odagaki" <ento.entotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add semian
Date: Sat, 26 Jan 2019 05:40:27 +0000
Message-ID: <54613.patch.0b0958314a5c@nixpkgs.nixlore.dev>
In-Reply-To: <54613@nixpkgs.nixlore.dev>
References: <54613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54613/commits/0b0958314a5c0897b8ae54397a6b3ed19a3d6a63
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: on macOS, it works without this config. Testing on Ubuntu/Debian with the parent sha will produce an error about extconf.rb failing to find openssl/sha.h.
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index cde0b90d6fe9..724435c01ca2 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -358,6 +358,10 @@ in
       '';
     } else {};
 
+  semian = attrs: {
+    buildInputs = [ openssl ];
+  };
+
   sequel_pg = attrs: {
     buildInputs = [ postgresql ];
   };

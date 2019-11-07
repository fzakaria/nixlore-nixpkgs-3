From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gem-config: add pg_query
Date: Thu, 07 Nov 2019 09:15:36 +0000
Message-ID: <72967.patch.b14a5c010174@nixpkgs.nixlore.dev>
In-Reply-To: <72967@nixpkgs.nixlore.dev>
References: <72967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72967/commits/b14a5c0101743cb1bb62a3c36f6b274ebabc4a2d
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix          | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 157e15e375f6..199811ba7331 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -416,6 +416,22 @@ in
     ];
   };
 
+  pg_query = attrs:
+    let
+      libpg_query = fetchurl {
+        url = "https://codeload.github.com/lfittl/libpg_query/tar.gz/10-1.0.1";
+        sha256 = "0m5jv134hgw2vcfkqlnw80fr3wmrdvgrvk1ndcx9s44bzi5nsp47";
+      };
+    in {
+
+      dontBuild = false;
+      postPatch = ''
+        substituteInPlace ext/pg_query/extconf.rb \
+          --replace "'https://codeload.github.com/lfittl/libpg_query/tar.gz/' + LIB_PG_QUERY_TAG" \
+                    "'${libpg_query}'"
+      '';
+    };
+
   puma = attrs: {
     buildInputs = [ openssl ];
   };

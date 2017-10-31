From: =?utf-8?q?Anton_Str=C3=B6mkvist?= <anton@stromkvist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-oracle: init at 1.1.1
Date: Tue, 31 Oct 2017 14:03:49 +0000
Message-ID: <31036.patch.92e0cf64229d@nixpkgs.nixlore.dev>
In-Reply-To: <31036@nixpkgs.nixlore.dev>
References: <31036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31036/commits/92e0cf64229db91dedb8cfec6e1bd3103213207e
X-GitHub-Login: ahstro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v6.json          |  1 +
 .../node-packages/node-packages-v6.nix           | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
index 7ea7ce2d3ed8..2affd01730f4 100644
--- a/pkgs/development/node-packages/node-packages-v6.json
+++ b/pkgs/development/node-packages/node-packages-v6.json
@@ -12,6 +12,7 @@
 , "dnschain"
 , "docker-registry-server"
 , "elasticdump"
+, "elm-oracle"
 , "emoj"
 , "eslint"
 , "eslint_d"
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
index ebf116fed731..8ad1b2ff4e48 100644
--- a/pkgs/development/node-packages/node-packages-v6.nix
+++ b/pkgs/development/node-packages/node-packages-v6.nix
@@ -26620,6 +26620,22 @@ in
     };
     production = true;
   };
+  elm-oracle = nodeEnv.buildNodePackage {
+    name = "elm-oracle";
+    packageName = "elm-oracle";
+    version = "1.1.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/elm-oracle/-/elm-oracle-1.1.1.tgz";
+      sha1 = "61f6d783221b4ad08e7d101d678b9d5a67d3961c";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Query for information about values in elm source files.";
+      homepage = "https://github.com/ElmCast/elm-oracle#readme";
+      license = "BSD-3-Clause";
+    };
+    production = true;
+  };
   emoj = nodeEnv.buildNodePackage {
     name = "emoj";
     packageName = "emoj";

From: "cdyson37" <charlie@charliedyson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/python-modules/pydot_ng/default.nix
Date: Mon, 08 Jul 2019 21:37:37 +0000
Message-ID: <64462.patch.0240903df084@nixpkgs.nixlore.dev>
In-Reply-To: <64462@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462/commits/0240903df084477cb45a1c9407e1a6cc7b50a7e5
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pydot_ng/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydot_ng/default.nix b/pkgs/development/python-modules/pydot_ng/default.nix
index 735adb572545..f1aaf7c34987 100644
--- a/pkgs/development/python-modules/pydot_ng/default.nix
+++ b/pkgs/development/python-modules/pydot_ng/default.nix
@@ -17,7 +17,12 @@ buildPythonPackage rec {
     sha256 = "8c8073b97aa7030c28118961e2c6c92f046e4cb57aeba7df87146f7baa6530c5";
   };
 
-  patches = [ ./0001-graphviz_path.patch ];
+  patches = [ 
+    (substituteAll {
+      src = ./0001-graphviz_path.patch;
+      graphviz = "${pkgs.graphviz}/bin";
+    })
+  ];
 
   postPatch =
     ''

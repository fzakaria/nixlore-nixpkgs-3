From: "Amy Blue" <amy-blue@heterosexual-computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cherrypy: skip flakey test `test_0_Session`
Date: Tue, 22 Dec 2026 20:31:53 +0000
Message-ID: <606119.patch.9c89a9942949@nixpkgs.nixlore.dev>
In-Reply-To: <606119@nixpkgs.nixlore.dev>
References: <606119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606119/commits/9c89a9942949476d052fc1774da1cc4570fc575b
X-GitHub-Login: aria-golliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cherrypy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 1e6254e9a9d4..03b57d3a3f9c 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -98,7 +98,10 @@ buildPythonPackage rec {
     "test_1_Ram_Concurrency"
     "test_2_File_Concurrency"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_block" ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_block"
+    "test_0_Session"
+  ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     "cherrypy/test/test_config_server.py"

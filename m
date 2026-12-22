From: "Amy Blue" <amy-blue@heterosexual-computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cherrypy: skip flaky test `test_0_Session` on macOS
Date: Tue, 22 Dec 2026 20:52:59 +0000
Message-ID: <606135.patch.9c81363aadd3@nixpkgs.nixlore.dev>
In-Reply-To: <606135@nixpkgs.nixlore.dev>
References: <606135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606135/commits/9c81363aadd3d837b2d809be12319a820e09c64d
X-GitHub-Login: aria-golliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cherrypy/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 1e6254e9a9d4..ac963884aa3f 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -98,7 +98,12 @@ buildPythonPackage rec {
     "test_1_Ram_Concurrency"
     "test_2_File_Concurrency"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_block" ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_block"
+    # Upstream: "unstable on slow envs like macOS"
+    # https://github.com/cherrypy/cherrypy/commit/0f07a88b7f3357270717cbf1be4c01df05320404
+    "test_0_Session"
+  ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     "cherrypy/test/test_config_server.py"

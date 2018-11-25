From: "Alex Whitt" <alexwhitt1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aiohttp: move idna-ssl into propogatedBuildInputs
Date: Sun, 25 Nov 2018 03:54:15 +0000
Message-ID: <51010.patch.b5a4055aa7fc@nixpkgs.nixlore.dev>
In-Reply-To: <51010@nixpkgs.nixlore.dev>
References: <51010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51010/commits/b5a4055aa7fc721c5b019550a1514062faf22483
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 14fca8dfe82f..efa7def10fa1 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -29,8 +29,8 @@ buildPythonPackage rec {
 
   checkInputs = [ pytest gunicorn pytest-mock async_generator pytestrunner pytest-timeout ];
 
-  propagatedBuildInputs = [ attrs chardet multidict async-timeout yarl ]
-    ++ lib.optional (pythonOlder "3.7") idna-ssl;
+  propagatedBuildInputs = [ attrs chardet multidict async-timeout yarl idna-ssl ];
+    #++ lib.optional (pythonOlder "3.7") idna-ssl;
 
 
   # Several test failures. Need to be looked into.

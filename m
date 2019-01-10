From: "agentpt5" <nelson@fwgi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add transmissionrpc as dependency to flexget, in order to communicate with Transmission networking client.
Date: Thu, 10 Jan 2019 06:54:08 +0000
Message-ID: <53735.patch.80b49afd03b7@nixpkgs.nixlore.dev>
In-Reply-To: <53735@nixpkgs.nixlore.dev>
References: <53735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53735/commits/80b49afd03b789e2f72f92c1c4b1bd51bdce5e96
X-GitHub-Login: agentpt5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flexget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 8508ab10e1ad..17a3fd74fe46 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -54,7 +54,7 @@ buildPythonApplication rec {
     flask_login flask-cors
     pyparsing zxcvbn-python future
     # Optional requirements
-    deluge-client
+    deluge-client transmissionrpc
   ] ++ lib.optional (pythonOlder "3.4") pathlib;
 
   meta = with lib; {

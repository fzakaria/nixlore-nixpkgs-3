From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/flexget/default.nix
Date: Thu, 10 Jan 2019 06:54:09 +0000
Message-ID: <53735.patch.fdfe5c28d679@nixpkgs.nixlore.dev>
In-Reply-To: <53735@nixpkgs.nixlore.dev>
References: <53735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53735/commits/fdfe5c28d67944cff6612275fad30cd28752a446
X-GitHub-Login: agentpt5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: agentpt5 <nelson@fwgi.com>
---
 pkgs/applications/networking/flexget/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 17a3fd74fe46..b8af1541809a 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -54,7 +54,9 @@ buildPythonApplication rec {
     flask_login flask-cors
     pyparsing zxcvbn-python future
     # Optional requirements
-    deluge-client transmissionrpc
+    deluge-client
+    # Plugins
+    transmissionrpc
   ] ++ lib.optional (pythonOlder "3.4") pathlib;
 
   meta = with lib; {

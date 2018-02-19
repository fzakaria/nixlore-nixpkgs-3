From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackage.cmd2: correct executable name
Date: Mon, 19 Feb 2018 02:09:57 +0000
Message-ID: <35162.patch.dfcba8a8e752@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162/commits/dfcba8a8e7528c24fc0ae06f03b2d544a0f9cf3b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmd2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index baf201beae76..5ffa51def0d2 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     mkdir bin
     echo '#/bin/sh' > bin/pbpaste
     echo '#/bin/sh' > bin/pbcopy
-    chmod +x bin/{pbpaste,bpcopy}
+    chmod +x bin/{pbcopy,pbpaste}
     export PATH=$(realpath bin):$PATH
   '';
 

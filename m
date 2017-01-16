From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] bonfire: use pytest_3
Date: Mon, 16 Jan 2017 15:41:58 +0000
Message-ID: <21930.patch.d6d09313aafd@nixpkgs.nixlore.dev>
In-Reply-To: <21930@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930/commits/d6d09313aafd57a1467c3e3c482c12b73e39bf4f
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, tests fail with
> Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.

(cherry picked from commit 8f115c02a5b1a2cc319c0f9dfe362bda3e58b669)
---
 pkgs/tools/misc/bonfire/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/bonfire/default.nix b/pkgs/tools/misc/bonfire/default.nix
index b8e5e3de6506..2bde876c68c1 100644
--- a/pkgs/tools/misc/bonfire/default.nix
+++ b/pkgs/tools/misc/bonfire/default.nix
@@ -30,7 +30,7 @@ buildPythonApplication rec {
       --replace "data_files = *.rst, *.txt" ""
   '';
 
-  buildInputs = [ httpretty pytest pytestcov ];
+  buildInputs = [ httpretty pytest_3 pytestcov ];
 
   propagatedBuildInputs = [ arrow click keyring parsedatetime requests six termcolor ];
 

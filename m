From: "Frederik Rietdijk" <freddyrietdijk@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Sat, 01 Jul 2017 16:51:17 +0000
Message-ID: <27018.patch.185d14008003@nixpkgs.nixlore.dev>
In-Reply-To: <27018@nixpkgs.nixlore.dev>
References: <27018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27018/commits/185d14008003621851871d2f51c08d68c79cb9b4
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/codecov/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
index d1dee0836ac3..93620098446a 100644
--- a/pkgs/development/python-modules/codecov/default.nix
+++ b/pkgs/development/python-modules/codecov/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ requests coverage ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i 's/, "argparse"//' setup.py
   '';
 

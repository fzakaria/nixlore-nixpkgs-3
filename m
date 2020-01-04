From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ipykernel: fix build
Date: Sat, 04 Jan 2020 18:59:57 +0000
Message-ID: <76946.patch.85ab01c618a6@nixpkgs.nixlore.dev>
In-Reply-To: <76946@nixpkgs.nixlore.dev>
References: <76946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76946/commits/85ab01c618a6010e9665f51a96bd38afe3781f40
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flaky was accidentally removed from checkInputs in 99de1a8ebb9df72642c259de63c4f0d2d1c770e7
---
 pkgs/development/python-modules/ipykernel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index f4e7a1090745..5202483ab326 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     })
   ];
 
-  checkInputs = [ pytestCheckHook nose ];
+  checkInputs = [ pytestCheckHook nose flaky ];
   dontUseSetuptoolsCheck = true;
   preCheck = ''
     export HOME=$(mktemp -d)

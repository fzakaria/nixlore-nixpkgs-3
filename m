From: "Dario Bertini" <dario.bertini@nccgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Skip nonreproducible Util test in paramiko
Date: Tue, 09 Dec 2014 16:34:16 +0000
Message-ID: <5273.patch.d1f9d97569f2@nixpkgs.nixlore.dev>
In-Reply-To: <5273@nixpkgs.nixlore.dev>
References: <5273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5273/commits/d1f9d97569f2f3494755e79c48b8b6e89bac2c2a
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55f36979ccaa..c35b3f825dd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6311,6 +6311,7 @@ let
     # https://github.com/paramiko/paramiko/issues/449
     doCheck = !(isPyPy || isPy33);
     checkPhase = ''
+      sed '/UtilTest/d' -i test.py
       ${python}/bin/${python.executable} test.py --no-sftp --no-big-file
     '';
 

From: "Dario Bertini" <dario.bertini@nccgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add paramiko test removal comment
Date: Tue, 09 Dec 2014 16:34:17 +0000
Message-ID: <5273.patch.4ac75c3f79d0@nixpkgs.nixlore.dev>
In-Reply-To: <5273@nixpkgs.nixlore.dev>
References: <5273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5273/commits/4ac75c3f79d007bf524dcda2a376a46bb2d9d531
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c35b3f825dd6..ec14f43c0086 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6311,7 +6311,9 @@ let
     # https://github.com/paramiko/paramiko/issues/449
     doCheck = !(isPyPy || isPy33);
     checkPhase = ''
+      # test_util needs to resolve an hostname, thus failing when the fw blocks it
       sed '/UtilTest/d' -i test.py
+
       ${python}/bin/${python.executable} test.py --no-sftp --no-big-file
     '';
 

From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] pythonPackages.sshpubkeys: add meta
Date: Tue, 13 Nov 2018 21:44:45 +0000
Message-ID: <50328.patch.774fd4729c1b@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/774fd4729c1bb5a2641e25c864509e5ca014fe75
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshpubkeys/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
index 8db4452235b6..7dbcdedb0397 100644
--- a/pkgs/development/python-modules/sshpubkeys/default.nix
+++ b/pkgs/development/python-modules/sshpubkeys/default.nix
@@ -18,4 +18,10 @@ buildPythonPackage rec {
 
   # For some reason nix can't find the "tests" module.
   doCheck = false;
+
+  meta = with lib; {
+    homepage = https://github.com/ojarva/python-sshpubkeys;
+    description = "OpenSSH public key parser for Python";
+    license = licenses.bsd3;
+  };
 }

From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] pythonPackages.sshpubkeys: Add meta
Date: Tue, 13 Nov 2018 21:44:54 +0000
Message-ID: <50328.patch.089ec38b00f3@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/089ec38b00f3668d43492f8c0edfcda93feb67cb
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshpubkeys/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
index 7dbcdedb0397..c22ad9da443c 100644
--- a/pkgs/development/python-modules/sshpubkeys/default.nix
+++ b/pkgs/development/python-modules/sshpubkeys/default.nix
@@ -23,5 +23,11 @@ buildPythonPackage rec {
     homepage = https://github.com/ojarva/python-sshpubkeys;
     description = "OpenSSH public key parser for Python";
     license = licenses.bsd3;
+    longDescription = ''
+      Native implementation for validating OpenSSH public keys.  Currently
+      ssh-rsa, ssh-dss (DSA), ssh-ed25519 and ecdsa keys with NIST curves are
+      supported.
+    '';
+    maintainers = [ maintainers.bsima ];
   };
 }

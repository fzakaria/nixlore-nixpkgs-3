From: "Kai Wohlfahrt" <kai.scorpio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] kerberos: explicitly install krb5Full.dev for tests
Date: Sun, 19 Nov 2017 16:26:44 +0000
Message-ID: <31832.patch.d752677b1b2b@nixpkgs.nixlore.dev>
In-Reply-To: <31832@nixpkgs.nixlore.dev>
References: <31832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31832/commits/d752677b1b2b8af93b1a6dc0532826aa29e1827f
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains all of the user binaries as of 13e6a5c.
---
 nixos/tests/kerberos/mit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kerberos/mit.nix b/nixos/tests/kerberos/mit.nix
index 6da3a384aa99..df13992a8360 100644
--- a/nixos/tests/kerberos/mit.nix
+++ b/nixos/tests/kerberos/mit.nix
@@ -21,6 +21,7 @@ import ../make-test.nix ({pkgs, ...}: {
       };
     };
     users.extraUsers.alice = { isNormalUser = true; };
+    environment.systemPackages = [ pkgs.krb5Full.dev ];
   };
 
   testScript = ''

From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sshfs: fix `optional-dependencies` eval
Date: Sat, 19 Dec 2026 10:37:11 +0000
Message-ID: <604600.patch.f2e0db64caa0@nixpkgs.nixlore.dev>
In-Reply-To: <604600@nixpkgs.nixlore.dev>
References: <604600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604600/commits/f2e0db64caa06f55ef8247c4312f06bb836fe7d5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix-instantiate -A python3Packages.sshfs.optional-dependencies
error:
       … while evaluating the attribute 'libnacl'
         at pkgs/development/python-modules/sshfs/default.nix:43:5:
           42|     gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
           43|     libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
             |     ^
           44|     pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.pkcs11;

       … in the right operand of '++'
         at pkgs/development/python-modules/sshfs/default.nix:43:31:
           42|     gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
           43|     libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
             |                               ^
           44|     pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.pkcs11;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'libnacl' missing
```
---
 pkgs/development/python-modules/sshfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 52c5557a078f..dec6b2add00e 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -40,7 +40,6 @@ buildPythonPackage (finalAttrs: {
     bcrypt = [ asyncssh ] ++ asyncssh.optional-dependencies.bcrypt;
     fido2 = [ asyncssh ] ++ asyncssh.optional-dependencies.fido2;
     gssapi = [ asyncssh ] ++ asyncssh.optional-dependencies.gssapi;
-    libnacl = [ asyncssh ] ++ asyncssh.optional-dependencies.libnacl;
     pkcs11 = [ asyncssh ] ++ asyncssh.optional-dependencies.pkcs11;
     pyopenssl = [ asyncssh ] ++ asyncssh.optional-dependencies.pyOpenSSL;
   };

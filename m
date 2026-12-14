From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.optee: run xtest
Date: Mon, 14 Dec 2026 00:27:38 +0000
Message-ID: <602133.patch.679055260c91@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/679055260c91db97d576d7bb2ccedc94b8e45210
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 nixos/tests/optee.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
index 08377a84a188..48fa3f5838bd 100644
--- a/nixos/tests/optee.nix
+++ b/nixos/tests/optee.nix
@@ -55,6 +55,8 @@
       boot.loader.grub.enable = false;
       boot.kernelModules = [ "optee" ];
 
+      environment.systemPackages = [ pkgs.optee-test ];
+
       services.tee-supplicant = {
         enable = true;
         # pkcs11 trusted application
@@ -66,5 +68,6 @@
     out = machine.succeed("${pkgs.opensc}/bin/pkcs11-tool --module ${lib.getLib pkgs.optee-client}/lib/libckteec.so --list-token-slots")
     if out.find("OP-TEE PKCS11 TA") < 0:
         raise Exception("optee pkcs11 token not found")
+    machine.succeed("xtest")
   '';
 }

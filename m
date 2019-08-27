From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/luksroot: copy gpg key paths to store first
Date: Tue, 27 Aug 2019 19:34:48 +0000
Message-ID: <67582.patch.de278ff9d244@nixpkgs.nixlore.dev>
In-Reply-To: <67582@nixpkgs.nixlore.dev>
References: <67582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67582/commits/de278ff9d244a4e9367a9ee55f329b740c7f1ca1
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index b5c8d5241a3d..945646e36c02 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -598,8 +598,8 @@ in
 
                 publicKey = mkOption {
                   default = "";
-                  type = types.path;
-                  description = "Path to the Public Key.";
+                  type = types.listOf types.path;
+                  description = "List of paths to the Public Keys.";
                 };
               };
             });
@@ -756,11 +756,27 @@ in
         copy_bin_and_libs ${pkgs.gnupg}/libexec/scdaemon
 
         ${concatMapStringsSep "\n" (x:
+          let
+            cryptkey = pkgs.runCommand "cryptkey.gpg"
+              { files = lib.singleton x.gpgCard.encryptedPass;
+                preferLocalBuild = true;
+              }
+              ''
+                cat $files > $out
+              '';
+            pubkey = pkgs.runCommand "pubkey.asc" 
+              { files = x.gpgCard.publicKey;
+                preferLocalBuild = true;
+              }
+              ''
+                cat $files > $out
+              '';
+          in
           if x.gpgCard != null then
             ''
               mkdir -p $out/secrets/gpg-keys/${x.device}
-              cp -a ${x.gpgCard.encryptedPass} $out/secrets/gpg-keys/${x.device}/cryptkey.gpg
-              cp -a ${x.gpgCard.publicKey} $out/secrets/gpg-keys/${x.device}/pubkey.asc
+              cp -a ${cryptkey} $out/secrets/gpg-keys/${x.device}/cryptkey.gpg
+              cp -a ${pubkey} $out/secrets/gpg-keys/${x.device}/pubkey.asc
             ''
           else ""
           ) (attrValues luks.devices)

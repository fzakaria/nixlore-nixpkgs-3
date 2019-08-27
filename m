From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/luksroot: cleanup
Date: Tue, 27 Aug 2019 19:34:49 +0000
Message-ID: <67582.patch.c64e0c2e0b73@nixpkgs.nixlore.dev>
In-Reply-To: <67582@nixpkgs.nixlore.dev>
References: <67582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67582/commits/c64e0c2e0b7376be9bec38867aeda7fa6d110ce8
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 40 +++++++++++---------------
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 945646e36c02..12ce9feb8d2f 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -756,31 +756,25 @@ in
         copy_bin_and_libs ${pkgs.gnupg}/libexec/scdaemon
 
         ${concatMapStringsSep "\n" (x:
-          let
-            cryptkey = pkgs.runCommand "cryptkey.gpg"
-              { files = lib.singleton x.gpgCard.encryptedPass;
-                preferLocalBuild = true;
-              }
-              ''
-                cat $files > $out
+          optionalString (x.gpgCard != null) (
+            let
+              gpg-keys = pkgs.runCommand "gpg-keys-${x.name}"
+                { cryptkey = lib.singleton x.gpgCard.encryptedPass;
+                  pubkey = x.gpgCard.publicKey;
+                  preferLocalBuild = true;
+                }
+                ''
+                  mkdir -p $out
+                  cat $cryptkey > $out/cryptkey.gpg
+                  cat $pubkey > $out/pubkey.asc
               '';
-            pubkey = pkgs.runCommand "pubkey.asc" 
-              { files = x.gpgCard.publicKey;
-                preferLocalBuild = true;
-              }
+            in
               ''
-                cat $files > $out
-              '';
-          in
-          if x.gpgCard != null then
-            ''
-              mkdir -p $out/secrets/gpg-keys/${x.device}
-              cp -a ${cryptkey} $out/secrets/gpg-keys/${x.device}/cryptkey.gpg
-              cp -a ${pubkey} $out/secrets/gpg-keys/${x.device}/pubkey.asc
-            ''
-          else ""
-          ) (attrValues luks.devices)
-        }
+                mkdir -p $out/secrets/gpg-keys/${x.device}
+                cp -a ${gpg-keys}/* $out/secrets/gpg-keys/${x.device}
+              ''
+          )
+        ) (attrValues luks.devices)}
       ''}
     '';
 

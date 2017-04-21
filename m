From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 12:33:01 +0000
Message-ID: <25057.c296178440@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296178440
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this to nixops (completely untested):
````
diff --git a/nix/keys.nix b/nix/keys.nix
index b6a1e6b..65c55bc 100644
--- a/nix/keys.nix
+++ b/nix/keys.nix
@@ -123,33 +123,35 @@ in
       "things to break."
     )];
 
-    system.activationScripts.nixops-keys = stringAfter [ "users" "groups" ]
-      ''
-        mkdir -p /run/keys -m 0750
-        chown root:keys /run/keys
-
-        ${optionalString config.deployment.storeKeysOnMachine
-            (concatStrings (mapAttrsToList (name: value:
-              let
-                # FIXME: The key file should be marked as private once
-                # https://github.com/NixOS/nix/issues/8 is fixed.
-                keyFile = pkgs.writeText name value.text;
-              in "ln -sfn ${keyFile} /run/keys/${name}\n")
-              config.deployment.keys)
-            + ''
-              # FIXME: delete obsolete keys?
-              touch /run/keys/done
-            '')
-        }
-
-        ${concatStringsSep "\n" (flip mapAttrsToList config.deployment.keys (name: value:
-          # Make sure each key has correct ownership, since the configured owning
-          # user or group may not have existed when first uploaded.
-          ''
-            [[ -f "/run/keys/${name}" ]] && chown '${value.user}:${value.group}' "/run/keys/${name}"
-          ''
-        ))}
-      '';
+    system.activationScripts.nixops-keys =
+      let script = ''
+          mkdir -p /run/keys -m 0750
+          chown root:keys /run/keys
+
+          ${optionalString config.deployment.storeKeysOnMachine
+              (concatStrings (mapAttrsToList (name: value:
+                let
+                  # FIXME: The key file should be marked as private once
+                  # https://github.com/NixOS/nix/issues/8 is fixed.
+                  keyFile = pkgs.writeText name value.text;
+                in "ln -sfn ${keyFile} /run/keys/${name}\n")
+                config.deployment.keys)
+              + ''
+                # FIXME: delete obsolete keys?
+                touch /run/keys/done
+              '')
+          }
+
+          ${concatStringsSep "\n" (flip mapAttrsToList config.deployment.keys (name: value:
+            # Make sure each key has correct ownership, since the configured owning
+            # user or group may not have existed when first uploaded.
+            ''
+              [[ -f "/run/keys/${name}" ]] && chown '${value.user}:${value.group}' "/run/keys/${name}"
+            ''
+          ))}
+        '';
+      # Generate the script in a separate file to avoid a "Argument list too long" with a huge number of keys.
+      in stringAfter [ "users" "groups" ] "source ${pkgs.writeText "setup-keys.sh" script}";
 
     systemd.services = (
       { nixops-keys =
````

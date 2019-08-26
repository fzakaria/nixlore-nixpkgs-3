From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Mon, 26 Aug 2019 03:45:36 +0000
Message-ID: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

This will be useful for the many people who accidentally delete their
configuration.nix file.

The alternative of changing the default of this option to true won't
work well because for some NixOS build, we can't assume for the
configuration file to be at the standard location. E.g. in nixops,
<nixos-config> will point to something completely different than what
the nixops evaluation thinks, therefore leaking the nixops deploy users
config into the deployment machines. See also https://github.com/NixOS/nixpkgs/pull/16922

This continues https://github.com/NixOS/nixpkgs/pull/24707

In the future we might want to add an option like `system.copySystemConfigurationDir = ./.` which would copy the whole directory the configuration is in.

Ping @danbst @techhazard @bobvanderlinden @ryantrinkle @vcunat

#### Things done

- [x] Tested that it works with
```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index a136678c6ef..4599d01e1ef 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -754,4 +754,13 @@ in {
     '';
   };
 
+  copySystemConfig = makeInstallerTest "copySystemConfig" (simple-test-config // {
+    extraConfig = ''
+      system.copySystemConfiguration = true;
+    '';
+    preBootCommands = ''
+      $machine->succeed("test -e /run/current-system/configuration.nix");
+    '';
+  });
+
 }
```
I don't think it's worth including this as another NixOS test though

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67475
base-commit: 3f4144c30a6351dd79b177328ec4dea03e2ce45f

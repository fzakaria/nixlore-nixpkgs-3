From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matterbridge service does not allow package to be overriden
Date: Fri, 26 Apr 2019 14:36:29 +0000
Message-ID: <60269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60269
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, services allow overriding the package they use. The Matterbridge service lacks this feature, which would be quite useful to allow user patching of the Matterbridge source.

Tentative patch (not tested):
```patch
diff --git a/nixos/modules/services/networking/matterbridge.nix b/nixos/modules/services/networking/matterbridge.nix
index 1fd63348c16..d1389bb89b2 100644
--- a/nixos/modules/services/networking/matterbridge.nix
+++ b/nixos/modules/services/networking/matterbridge.nix
@@ -19,6 +19,13 @@ in
     services.matterbridge = {
       enable = mkEnableOption "Matterbridge chat platform bridge";
 
+      package = mkOption {
+        type = types.path;
+        default = pkgs.matterbridge;
+        defaultText = "pkgs.matterbridge";
+        description = "The Matterbridge package.";
+      };
+
       configPath = mkOption {
         type = with types; nullOr str;
         default = null;
@@ -109,7 +116,7 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.matterbridge.bin}/bin/matterbridge -conf ${matterbridgeConfToml}";
+        ExecStart = "${cfg.package.bin}/bin/matterbridge -conf ${matterbridgeConfToml}";
         Restart = "always";
         RestartSec = "10";
       };

```

Cc @ryantm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60269

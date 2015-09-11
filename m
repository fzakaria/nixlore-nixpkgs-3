From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Fri, 11 Sep 2015 21:56:15 +0000
Message-ID: <9801.c139670214@nixpkgs.nixlore.dev>
In-Reply-To: <9801@nixpkgs.nixlore.dev>
References: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801#issuecomment-139670214
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this:

```
diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index ba078cc..20f06b5 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -45,7 +45,8 @@ in
       };
     storageDriver =
       mkOption {
-        type = types.enum ["aufs" "btrfs" "devicemapper" "overlay" "zfs"];
+        type = types.nullOr (types.enum ["aufs" "btrfs" "devicemapper" "overlay" "zfs"]);
+        default = null;
         description =
           ''
             This option determines which Docker storage driver to use.
@@ -86,6 +87,14 @@ in
   ###### implementation

   config = mkIf cfg.enable (mkMerge [
+    { assertions = [ {
+        assertion = cfg.storageDriver != null;
+        message = ''
+          Option services.docker.storageDriver is not defined (required because
+          services.docker.enable is true).
+        '';
+        } ];
+    }
     { environment.systemPackages = [ pkgs.docker ];
       users.extraGroups.docker.gid = config.ids.gids.docker;
     }
```

But got "error: cannot coerce null to a string". Is it because the mkMerge causes the option to be evaluated before the assert?

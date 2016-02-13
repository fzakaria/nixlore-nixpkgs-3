From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grafana service broken on NixOS 15.09
Date: Sat, 13 Feb 2016 15:23:48 +0000
Message-ID: <12970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12970
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't start because of wrong attrpath being used in the NixOS module.

I tried untangling relevant changes from master, but failed (too complex, goPackages changes).

If we drop cherry-picking, this simple patch will do:

``` patch
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 1ab1869..08cd451 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -205,7 +205,7 @@ in {

     package = mkOption {
       description = "Package to use.";
-      default = pkgs.goPackages.grafana;
+      default = pkgs.goPackages.grafana.bin;
       type = types.package;
     };
```

The reason I'm making this issue, instead of just pushing the above patch, is that I guess we'd also like to update grafana to a stable version. NixOS 15.09 currently runs grafana-2.0.0-beta1, whereas latest is 2.6 (already on master). So I'd rather not commit directly to release-15.09 and make the branches diverge even more, unless necessary.

CC @offlinehacker for input.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12970

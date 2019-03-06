From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 14:00:15 +0000
Message-ID: <56922.rc262952191@nixpkgs.nixlore.dev>
In-Reply-To: <56922.rc262826629@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.rc262826629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r262952191
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network.target" ];
> +      after = ["network.target" ];
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${cfg.package}/bin/knotd --config=${knotConfCheck configFile} --socket=${socketFile} ${concatStringsSep " " cfg.extraArgs}";
> +        ExecReload = "${cfg.package}/bin/knotc --config=${knotConfCheck configFile} --socket=${socketFile} reload";

I briefly discussed with @mweinelt on how to do that since he wasn't sure. My recommended way would be changing it as below.

```patch
diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
index df117071630..9ac7763152c 100644
--- a/nixos/modules/services/networking/knot.nix
+++ b/nixos/modules/services/networking/knot.nix
@@ -13,6 +13,22 @@ let
     ln -s ${configFile} $out
     knotc --config=${configFile} conf-check
   '';
+  cli-wrappers = pkgs.stdenv.mkDerivation {
+    name = "knot-cli-wrappers";
+    buildInputs = [ pkgs.makeWrapper ];
+    buildCommand = ''
+      mkdir -p $out/bin
+      makeWrapper ${cfg.package}/bin/knotc "$out/bin/knotc" \
+        --add-flags "--config=${configFile}" \
+        --add-flags "--socket=${socketFile}"
+      makeWrapper ${cfg.package}/bin/keymgr "$out/bin/keymgr" \
+        --add-flags "--config=${configFile}"
+      for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck
+      do
+          ln -s "${cfg.package}/bin/$executable" "$out/bin/$executable"
+      done
+    '';
+  };
 in {
   options = {
     services.knot = {
@@ -55,7 +71,7 @@ in {
       serviceConfig = {
         Type = "notify";
         ExecStart = "${cfg.package}/bin/knotd --config=${knotConfCheck configFile} --socket=${socketFile} ${concatStringsSep " " cfg.extraArgs}";
-        ExecReload = "${cfg.package}/bin/knotc --config=${knotConfCheck configFile} --socket=${socketFile} reload";
+        ExecReload = "${cli-wrappers}/bin/knotc reload";
         CapabilityBoundingSet="CAP_NET_BIND_SERVICE CAP_SETPCAP";
         AmbientCapabilities="CAP_NET_BIND_SERVICE CAP_SETPCAP";
         NoNewPrivileges=true;
@@ -69,24 +85,7 @@ in {
       };
     };
 
-   environment.systemPackages = let
-      cli-wrappers = pkgs.stdenv.mkDerivation {
-        name = "knot-cli-wrappers";
-        buildInputs = [ pkgs.makeWrapper ];
-        buildCommand = ''
-          mkdir -p $out/bin
-          makeWrapper ${cfg.package}/bin/knotc "$out/bin/knotc" \
-            --add-flags "--config=${configFile}" \
-            --add-flags "--socket=${socketFile}"
-          makeWrapper ${cfg.package}/bin/keymgr "$out/bin/keymgr" \
-            --add-flags "--config=${configFile}"
-          for executable in kdig khost kjournalprint knsec3hash knsupdate kzonecheck
-          do
-              ln -s "${cfg.package}/bin/$executable" "$out/bin/$executable"
-          done
-        '';
-      };
-    in [ cli-wrappers ];
+   environment.systemPackages = [ cli-wrappers ];
 
   };
 ```

From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] systemd.generators: Generate folders via environment.etc.
Date: Thu, 24 Mar 2016 14:49:14 +0000
Message-ID: <14178.patch.e366d8294ee3@nixpkgs.nixlore.dev>
In-Reply-To: <14178@nixpkgs.nixlore.dev>
References: <14178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14178/commits/e366d8294ee3afedfd951222ec8a8fc8c60c1063
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 244a4cd61f0f..3f497566ff11 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -636,11 +636,16 @@ in
     environment.systemPackages = [ systemd ];
 
     environment.etc = let
-      generators = (fold (p: attrs: let path = "${p}/lib/systemd/system-generators";
-                                    in attrs // (mapAttrs' (name: _: nameValuePair name "${path}/${toString name}")
-                                                           (builtins.readDir "${path}")))
-                         cfg.generators
-                         cfg.generator-packages);
+      # generate contents for /etc/systemd/system-generators from
+      # systemd.generators and systemd.generator-packages
+      generators = pkgs.runCommand "system-generators" { packages = cfg.generator-packages; } ''
+        mkdir -p $out
+        for package in $packages
+        do
+          ln -s $package/lib/systemd/system-generators/* $out/
+        done;
+        ${concatStrings (mapAttrsToList (generator: target: "ln -s ${target} $out/${generator};\n") cfg.generators)}
+      '';
     in ({
       "systemd/system".source = generateUnits "system" cfg.units upstreamSystemUnits upstreamSystemWants;
 
@@ -680,7 +685,9 @@ in
 
         ${concatStringsSep "\n" cfg.tmpfiles.rules}
       '';
-    } // mapAttrs' (n: v: nameValuePair "systemd/system-generators/${n}" {"source"=v;}) generators);
+
+      "systemd/system-generators" = { source = generators; };
+    });
 
     system.activationScripts.systemd = stringAfter [ "groups" ]
       ''

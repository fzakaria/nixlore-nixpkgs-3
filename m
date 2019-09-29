From: "nurelin" <nurelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshKey in nix.buildMachines can inadvertently be imported into the nix store
Date: Sun, 29 Sep 2019 10:47:40 +0000
Message-ID: <69900.c536282675@nixpkgs.nixlore.dev>
In-Reply-To: <69900@nixpkgs.nixlore.dev>
References: <69900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69900#issuecomment-536282675
X-GitHub-Login: nurelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like this:

```patch
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 3826f728afd..2209153fdc9 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -392,6 +392,13 @@ in

   config = {

+    assertions = builtins.map
+    (machine: {
+      assertion = builtins.isString machine.sshKey;
+      message = "The option sshKey in ${machine.hostName} must be a string";
+    })
+    (builtins.filter (machine: builtins.hasAttr "sshKey" machine) cfg.buildMachines);
+
     nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
     nix.binaryCaches = [ "https://cache.nixos.org/" ];
```

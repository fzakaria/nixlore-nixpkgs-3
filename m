From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2026-10-25 -> 0-unstable-2026-12-12
Date: Tue, 15 Dec 2026 09:50:34 +0000
Message-ID: <601973.r6348369177@nixpkgs.nixlore.dev>
In-Reply-To: <601973@nixpkgs.nixlore.dev>
References: <601973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601973#pullrequestreview-6348369177
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built, tested with `nixosTests.searx` and running interactively `nixosTests.searx.fancy` with the patch below. All looks good.
```diff
diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index ad2563f7f600..7c35ef3fffcb 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -61,9 +61,15 @@
     name = "searx-fancy";
     meta.maintainers = pkgs.searxng.meta.maintainers;
 
-    containers.fancy =
+    nodes.fancy =
       { config, lib, ... }:
       {
+        networking.firewall.allowedTCPPorts = [ 80 ];
+        virtualisation.forwardPorts = lib.singleton {
+          from = "host";
+          host.port = 80;
+          guest.port = 80;
+        };
         services.searx = {
           enable = true;
           settings = {

```

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>

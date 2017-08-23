From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nameservers -> resolv.conf <- services.resolved.enable
Date: Wed, 23 Aug 2017 09:06:14 +0000
Message-ID: <28496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28496
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Switching namerserver configuration from `networking.nameservers = [ ... ]` style to `services.resolved.enable = true` and rolling back didn't refill `/etc/resolv.conf` with original nameservers.

What makes this utterly bad - it breaks NixOS principle of rollbacks and broken DNS caused lot's of failures afterwards, which rollback didn't fix.

### Steps to reproduce

This failes on the last step - ` /etc/resolv.conf` is cleared
```
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, lib, ...} :
let
  poison = "8.9.10.11";
  client_base = rec {
    networking.firewall.enable = false;
    networking.nameservers = lib.mkForce [
       poison
    ];
    # prevent make-test.nix to change IP
    networking.interfaces = {
      eth1.ip4 = lib.mkOverride 0 [ ];
    };
  };
in {
  name = "networking-namerservers-resolved";
  meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ danbst ];
  };

  nodes = {
    client = { lib, pkgs, ... }: {
      imports = [ client_base ];
    };

    client_resolved = { lib, pkgs, ... }: {
      imports = [ client_base ];

      services.resolved.enable = true;
    };
  };

  testScript = {nodes, ...}: let
    originalSystem = nodes.client.config.system.build.toplevel;
    resolvedSystem = nodes.client_resolved.config.system.build.toplevel;
  in ''
    $client->start();
    $client->waitForUnit("default.target");

    $client->succeed("grep -q ${poison} /etc/resolv.conf >&2");

    $client->succeed("${resolvedSystem}/bin/switch-to-configuration test >&2");

    $client->succeed("${originalSystem}/bin/switch-to-configuration test >&2");
    $client->succeed("grep -q ${poison} /etc/resolv.conf >&2");
  '';

})
```
### Potential fix
My fix is to restart network-setup when `systemd.resolved.enable` changes, but this is obviously a hack, and not a solution. Or it is? I don't have enough knowledge on what might go wrong here.
```
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index f6f104ce7a..4a8fe53df7 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -100,6 +100,8 @@ let

             script =
               ''
+                # This script should restart when ${toString config.services.resolved.enable} changed
+                 
                 # Set the static DNS configuration, if given.
                 ${pkgs.openresolv}/sbin/resolvconf -m 1 -a static <<EOF
                 ${optionalString (cfg.nameservers != [] && cfg.domain != null) ''
```
## Technical details

* System: nixos 17.03 and master checked

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28496

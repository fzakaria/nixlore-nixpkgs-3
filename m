From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Sun, 04 Dec 2016 00:36:53 +0000
Message-ID: <20886.c264675740@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-264675740
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for a pointer. Looks like I skipped large part of documentation. Also, looking at firewall test, I do understand now  that my intent can be implemented. But first let's consider two cases:

1. We are changing system configuration via `/etc/nixos/configuration.nix` and applying changes with `$machine->succeed("NIXOS_CONFIG=/etc/nixos/configuration.nix nixos-rebuild switch"`
  This is where `virtualisation.writableStore` should come handy.
2. We are switching between prebuilt configurations, with `switch-to-configuration` instead of `nixos-rebuild switch`. This is very much the same, because we care mostly about activation step.

So, first case is closer to user experience, but hard to implement (how would you know what is `configuration.nix` content in virtual environment? and how would you express the change?)

As for the second case, it is doable. Here is an example that shows problem with `networking.nat`:
```
let execSwitchTo = cfg: "${cfg.config.system.build.toplevel}/bin/switch-to-configuration test";

in import <nixpkgs/nixos/tests/make-test.nix> rec {

  nodes.machine = {
    networking.firewall.enable = false;
  };
  nodes.enableNat = {
    networking.firewall.enable = false;    
    networking.nat.enable = true;
  };

  testScript = { nodes, ...}: ''
      $machine->start;
      $machine->waitForUnit("default.target");

      # This shows that NAT is started automatically after boot
      $enableNat->start;
      $enableNat->waitForUnit("default.target");
      $enableNat->succeed("systemctl status nat");

      # This shows that NAT isn't started after nixos-rebuild switch, it
      # should be started manually
      $machine->succeed("${execSwitchTo nodes.enableNat}");
      $machine->waitForUnit("default.target");
      $machine->fail("systemctl status nat");
      $machine->succeed("systemctl start nat");
      $machine->succeed("systemctl status nat");
    '';
}
```
But it looks hacky.
- instead of expressing *a change* of a system, we do the switch to completely different system, with different IP
- we don't express *a change*, we supply full configs every time (I hope there is a function, that do same merge operations as `imports = [ ... ]` do)

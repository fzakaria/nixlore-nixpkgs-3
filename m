From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] datadog-agent: fix extraIntegrations
Date: Thu, 27 Jun 2019 18:08:23 +0000
Message-ID: <63864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63864
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override that builds the custom python for integrations-core was overriding python, but pythonPackages was still being inherited from a call to `datadog-integrations-core {}`, causing service.datadog-agent.extraIntegrations to be ignored.

###### Motivation for this change

`services.datadog-agent.extraIntegrations` failed to include varnish related files from datadogs `integration-core` repo when I tried to include varnish.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There isn't an integrated nixos test for datadog, but you can run the daemon and validate scripts without a functional API key or network access (assuming the checks don't need external network access). I used this snippet to validate my varnish change succeeded.
```
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} : {
  name = "datadog";

  nodes = {
    machine =
      { ... }:
      {
        imports = [ ../modules/profiles/minimal.nix ];
        services.datadog-agent.enable = true;
        users.groups.varnish.members = [ "datadog" ];
        services.datadog-agent.apiKeyFile = "/dev/null";
        services.datadog-agent.extraIntegrations = {
          varnish = (ps: [ ]);
        };
        services.datadog-agent.checks = {
          varnish = {
            init_config = {};
            instances = [{
              varnishstat = "${pkgs.varnish}/bin/varnishstat";
            }];
          };
        };
        services.varnish.enable = true;
        services.varnish.config = ''
          vcl 4.0;
          backend foo {
            .host = "127.0.0.1";
            .port = "8080";
          }
        '';
      };
    };

    testScript = ''
      startAll;
      $machine->waitForUnit("varnish.service");
      $machine->succeed("sleep 30");
      $machine->fail("journalctl -b -u datadog-agent | grep -q 'Error running check varnish'");
    '';
  })
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63864
base-commit: 93bf43d99c930ec7dd638e8e68e255a194e462f3

From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] osquery: init at 2.5.2
Date: Thu, 13 Jul 2017 01:04:57 +0000
Message-ID: <27347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'd like to use osquery: https://osquery.io/

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The `osqueryd` daemon can be configured in NixOS like so:

```nix
{ config, lib, pkgs, ... }:

with lib;

{ services.osquery.enable = true;
  services.osquery.extraConfig = {
    schedule = {
      # a simple example of logging added/removed processes (by pid and name):
      processes = {
        query = "SELECT pid, name FROM processes;";
        interval = 10;
      };
    };
    packs = {
      # standard packs can be referenced like so:
      monitoring = "${pkgs.osquery}/share/osquery/packs/osquery-monitoring.conf";
    };
  };

}
```

As time goes by, we can try to expand the support for legitimate configuration options, but that's out of scope for this PR; for now, `extraConfig` provides an escape hatch (we'll want this anyway, since the config file schema is large, and we'll undoubtedly provide only subset as direct NixOS options at any given moment; we should allow people to easily express the config settings in the interim). The settings in `extraConfig` are merged recursively, so separate NixOS config files can specify separate schedules, packs, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27347
base-commit: 907fa51d680c3c0b1646f1e01955c8cba6a48f11

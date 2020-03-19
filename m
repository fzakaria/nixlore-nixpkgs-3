From: "majewsky" <majewsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana-6.6.2 is not in the binary cache
Date: Thu, 19 Mar 2020 14:27:56 +0000
Message-ID: <82942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82942
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The current derivation for the `grafana` package in NixOS 19.09 is not available in the binary cache. This would not be a problem in itself, but since its derivation uses the Go 1.13 compiler (`go_1_13` package) which also is not in the binary cache, Nix tries to build the Go compiler, which fails because of OOM on my machines.

**To Reproduce**
On NixOS 19.09, do `nix-channel --update && nix-env -iA nixos.grafana`.

**Expected behavior**
Should pull from the binary cache since I haven't overridden any attributes on the package.

**Screenshots**

```
$ nix-env -iA nixos.grafana   
installing 'grafana-6.6.2'
these derivations will be built:
  /nix/store/nysjh1jxrmi90vwdlda5qdfhzk2b84np-remove-references-to.drv
  /nix/store/rzxzjrighiz47pblg6d62payn8424zly-go-1.13.8.drv
  /nix/store/113gh4dafiafby0l8gv9z40mcqmkidc9-grafana-6.6.2.drv
building '/nix/store/nysjh1jxrmi90vwdlda5qdfhzk2b84np-remove-references-to.drv'...
building '/nix/store/rzxzjrighiz47pblg6d62payn8424zly-go-1.13.8.drv'...
...
...
fatal error: runtime: out of memory
```

The exact error will be different based on the amount of system memory and how many builds are running in parallel (esp. during `nixos-rebuild` where I first observed this).

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.109, NixOS, 19.09.2260.3b9b10e49be (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2284.bf7c0f0461e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ grafana ]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82942

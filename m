From: "hschaeidt" <hschaeidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Fix snmp exporter
Date: Fri, 07 Oct 2016 08:53:00 +0000
Message-ID: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Deploying with nixops to virtualbox caused `error: attribute ‘snmpExporter’ missing, at /Users/hschaeidt/.nix-defexpr/channels/nixpkgs/nixos/modules/services/monitoring/prometheus/snmp-exporter.nix:6:9` even when not using prometheus.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19319
base-commit: cc78db62be58adbe6d3a4ffc788dee398ba11407

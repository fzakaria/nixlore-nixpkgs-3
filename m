From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] The systemd unit for k3s should differ between agents and servers
Date: Wed, 22 Apr 2020 21:07:44 +0000
Message-ID: <85813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85813
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The agent part of k3s doesn't notify systemd of startup and should therefore be of type "exec" rather than "notify". As far as I can tell the ansible template is wrong. When actually fetching the installation script via https://get.k3s.io you see that they use different systemd types for agents and servers.
Since I've had my own k3s module for a while I happen to know that this is indeed the case since agents won't start properly without this (but you won't notice in single node "clusters" ofc).

Further verification that this is the case here:
https://github.com/rancher/k3s/blob/553517e19433c6b3e58fd25e7ac83ed9b6d5fe1e/pkg/cli/server/server.go#L183 - server does notify systemd

The agent lacks this notification:
https://github.com/rancher/k3s/blob/master/pkg/cli/agent/agent.go

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85813
base-commit: 994e4b8d2dce61f7370fcdbf2e669bb3dee28db5

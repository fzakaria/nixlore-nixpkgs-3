From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kubernetes: upgrade CoreDNS 1.3.1 -> 1.5.0
Date: Mon, 06 May 2019 00:29:47 +0000
Message-ID: <61025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61025
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrade the installed version of the Kubernetes cluster dns service.  I was trying to solve #61023 which describes an issue with intermittent name resolution failure on alpine. When I saw that 1.3.1 is almost five months old I decided to try with this upgrade

There has been a slightly change in the configuration of the service.  The the container failed  to start with the `proxy`. As it appears, [*proxy* plugin has been moved to to the external plugins](https://coredns.io/2019/03/03/coredns-1.4.0-release/) in 1.4.0 and `forward` can be used in its place. Also it's what the [default configuration of coredns](https://github.com/coredns/deployment/blob/master/kubernetes/coredns.yaml.sed#L64) is using.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61025
base-commit: 83d6250145ce6ad3c1fb173ec6321268e23d0f44

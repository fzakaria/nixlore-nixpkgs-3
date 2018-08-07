From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [rdy]iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 09:40:26 +0000
Message-ID: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...via passing libelf as a buildinput.

###### Motivation for this change
I want to attach some filters to my interfaces  via tc
```
IF="enp4s0"
sudo tc qdisc add dev "$IF" clsact
sudo tc filter add dev "$IF" ingress bpf obj test_ebpf_tc.o section action direct-action
```
but this failed with
```
No ELF library support compiled in.
Unable to load program
```
###### Things done
just passed libelf as a buildinput then iproute's ./configure scripts picks it up.

I can make it optional if need be.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44598
base-commit: f0fcbafa983355ef6212bb28122535c44c450954

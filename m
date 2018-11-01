From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dropwatch: init at 1.5
Date: Thu, 01 Nov 2018 15:25:10 +0000
Message-ID: <49593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49593
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #38135

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```shell
$ nix path-info -S ./result/
/nix/store/2jihsxcvphkfxydgf6a8hdyzjgwq7fyk-dropwatch-1.5          39180320
```
```shell
$ sudo ./result/bin/dropwatch -l kas
Initalizing kallsyms db
dropwatch> start
Enabling monitoring...
Kernel monitoring activated.
Issue Ctrl-C to stop monitoring
2 drops at icmp_rcv+12a (0xffffffffac34410a)
2 drops at icmp_rcv+12a (0xffffffffac34410a)
2 drops at icmp_rcv+12a (0xffffffffac34410a)
1 drops at icmp_rcv+12a (0xffffffffac34410a)
2 drops at icmp_rcv+12a (0xffffffffac34410a)
1 drops at icmp_rcv+12a (0xffffffffac34410a)
1 drops at icmp_rcv+12a (0xffffffffac34410a)
2 drops at icmp_rcv+12a (0xffffffffac34410a)
1 drops at icmp_rcv+12a (0xffffffffac34410a)
13 drops at skb_release_data+9f (0xffffffffac2b4f8f)
2 drops at tcp_v4_rcv+160 (0xffffffffac332a30)
1 drops at nf_hook_slow+99 (0xffffffffac3046b9)
3 drops at tcp_v4_rcv+160 (0xffffffffac332a30)
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49593
base-commit: 7b5a3294493b3e983d7cb5d5c5347999dc7d4092

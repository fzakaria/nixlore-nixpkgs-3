From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iptables: 1.6.2 -> 1.8.2
Date: Thu, 29 Nov 2018 22:23:40 +0000
Message-ID: <51252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51252
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump
\+ enabled BPF compiler by default since BPF is the future of Linux packet filtering.
It adds the `nfbpf_compile` command which compiles a PCAP expression into a BPF bytecode that can then be used in a rule.

Changelog 1.8.0:
https://www.netfilter.org/projects/iptables/files/changes-iptables-1.8.0.txt

Changelog 1.8.1:
https://www.netfilter.org/projects/iptables/files/changes-iptables-1.8.1.txt

Changelog 1.8.2:
https://www.netfilter.org/projects/iptables/files/changes-iptables-1.8.2.txt

/cc @fpletz as maintainer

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```shell
$ nix path-info -sS /nix/store/mdm7f4mka3dqdkvj1nz8gckzzad1hqqq-iptables-1.6.2
/nix/store/mdm7f4mka3dqdkvj1nz8gckzzad1hqqq-iptables-1.6.2          2289496        27871656

$ nix path-info -sS /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2
/nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2          2475784        30194448

$ /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/iptables --version
iptables v1.8.2 (legacy)

$ /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/iptables-nft --version
iptables v1.8.2 (nf_tables)

$ /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/nfbpf_compile 
Usage:    /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/nfbpf_compile [link] '<program>'

          link is a pcap linklayer type:
          one of EN10MB, RAW, SLIP, ...

Examples: /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/nfbpf_compile RAW 'tcp and greater 100'
          /nix/store/5wnbybbm1nifhh4a931vb9lnrf40hz08-iptables-1.8.2/bin/nfbpf_compile EN10MB 'ip proto 47'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51252
base-commit: 071eba26a486e1b86df157a0d5e5d460e740e13a

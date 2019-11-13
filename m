From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] samba: 4.10.10 -> 4.11.3
Date: Wed, 13 Nov 2019 00:31:33 +0000
Message-ID: <73315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73315
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
~https://nvd.nist.gov/vuln/detail/CVE-2019-10218~
~https://nvd.nist.gov/vuln/detail/CVE-2019-14833~
~https://nvd.nist.gov/vuln/detail/CVE-2019-14847~

This was originally a security bump, but that was taken care of through a bump to 4.10.10. Still, I did the work to get 4.11 working across platforms so here it is...

In the 4.10 -> 4.11 bump, we seem to need `gnutls` unconditionally now, domain controller support or not. Would welcome testing on this, the nixos samba test currently hangs building the vm on my machine, old samba or new...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73315
base-commit: a6298636a6dc0da25e4b3480ce82c6205165c1ab

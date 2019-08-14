From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.03] nginx: apply patches from 1.16.1 for HTTP/2 vulnerabilities
Date: Wed, 14 Aug 2019 06:16:10 +0000
Message-ID: <66605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66605
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixing CVE-2019-9511, CVE-2019-9513, CVE-2019-9516 affecting HTTP/2 protocol in nginx 1.14.2 and 1.15.10.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I am running a patched 1.14.2 on my web servers (low traffic) without any issue. 1.15.10 was only tested to compile correctly. I have based this PR on `release-19.03`, should I base it on staging instead?

###### Notify maintainers

cc @thoughtpolice @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66605
base-commit: 65729e08178c25139683316d3c246e35a4643e80

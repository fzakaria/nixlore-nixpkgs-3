From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networking: Add an option whether to use a local DNS resolver
Date: Tue, 02 Oct 2018 16:44:23 +0000
Message-ID: <47669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47669
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autodetection is normally fine but e.g. if one runs BIND as an
authoritative DNS server without caching or forwarding this can be
problematic (the host won't be able to resolve any DNS requests). By
introducing an option for this behaviour it is easily possible to
explicitly enable or disable the use of a local resolver, which will
override the autodetection.

CC: @regellosigkeitsaxiom @wkennington @vcunat (based on the contributions)

I've tested this change and it works, but there are many alternative implementations (didn't have time to think much about it...). I'm open for suggestions if anyone has a better idea :)

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47669
base-commit: 4d1abc44199c8957105f538119c2d19d67aee26f

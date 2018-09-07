From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/generators.nix: broaden toINI usage
Date: Fri, 07 Sep 2018 08:39:12 +0000
Message-ID: <46303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46303
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In home-manager, we generate configurations for different programs, like mbsync with this kind of config
```
IMAPAccount gmail
CertificateFile "/etc/ssl/certs/ca-certificates.crt"
Host "imap.gmail.com"
SSLType "IMAPS"
```
or with toml like (like in the MUA alot)

I would like to reuse the toINI function in nixpkgs to generate these config via overriding
mkSectionName and mkKeyValue but overriding mkSectionName doesn't get rid of the [ ] as I would like to to generate the previous example.

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/46303
base-commit: 61e0bcdb6c39f6a14ae9235cb2af8450108a08f4

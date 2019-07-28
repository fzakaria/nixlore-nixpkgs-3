From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amass: 2.9.11 -> 3.0.25
Date: Sun, 28 Jul 2019 06:12:30 +0000
Message-ID: <65491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65491
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tested locally, works very well
```
 λ  ./result/bin/amass enum -aw /nix/store/vlvjqlpi8w6brqpdnv1bk3pigbvh0hs7-amass-3.0.25-wordlists/all.txt.gz -d gooogle.com
accounts.gooogle.com
adwords.gooogle.com
translate.gooogle.com
sms.gooogle.com
adsense.gooogle.com
gooogle.com
desktop.gooogle.com
groups.gooogle.com

OWASP Amass v3.0.25                               https://github.com/OWASP/Amass
--------------------------------------------------------------------------------
8 names discovered - api: 2, scrape: 5, dns: 1
--------------------------------------------------------------------------------
ASN: 15169 - GOOGLE - Google LLC
        74.125.20.0/24          6    Subdomain Name(s)
        2607:f8b0::/32          3    Subdomain Name(s)
        74.125.195.0/24         6    Subdomain Name(s)
        216.58.192.0/22         2    Subdomain Name(s)
        172.217.6.0/24          1    Subdomain Name(s)
        64.233.165.0/24         6    Subdomain Name(s)

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65491
base-commit: 184beb523653d5058b584b320bdd3d5b8352189f

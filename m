From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 29 Feb 2020 13:45:18 +0000
Message-ID: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #81069

###### Motivation for this change

Changes to `security.acme.certs.<fqdn>` (like chmod, chown, extraDomains) should be realized after a rebuild, therefore add the acme service to `multi-user.target` as proposed by @infinisil in #81069.

This has the added benefit that the certificate is also checked for validity on boot.

Since the renewal check is local this will not be affected by any rate limits on the remote ACME service.

This is completely untested, I will get to that later tonight.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@aanderse @emilazy @flokli @Infinisil @arianvp @m1cr0man

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81371
base-commit: cf6477076b4ea05e9dcf1e6dda565604076ec6d8

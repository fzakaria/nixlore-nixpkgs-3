From: "sdier" <sdier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Allow duosec to be used in nixos as a pam module.
Date: Thu, 14 Feb 2019 23:15:31 +0000
Message-ID: <55792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55792
X-GitHub-Login: sdier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of no idea dog here -- I'm not entirely sure I understand the testing requirements yet for a nixos-only change.  Please let me know if I misunderstood what to do.

Also, while I updated documentation in the nixos module, if additional documentation is needed please let me know where it should go.

Thanks!

###### Motivation for this change
Make it possible to configure duosec with pam for ssh.  It allows folks to use ssh keys without a 2FA prompt, but passwords with a 2FA prompt.

###### Things done

I tested this by installing settings on a machine with ssh with this configuration:
services.openssh.enable = true;
security.duosec.pam.enable = true;
security.duosec.autopush = true;
security.pam.services.sshd.duoSecurity.enable = true;

I did manual tests:
* Input of an invalid password does not prompt duo security.
* Input of a valid password creates a prompt to duo.
* Rejection of duo does not allow login.
* Repeated invalid passwords do not allow login.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55792
base-commit: d97724e9ffe00ffdca99c3cc1437ea72765c62c3

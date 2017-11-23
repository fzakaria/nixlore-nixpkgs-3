From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update sssd integration with pam as documented by RedHat
Date: Thu, 23 Nov 2017 12:42:47 +0000
Message-ID: <31969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31969
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was working on setting up an integration for NixOS instances with FreeIPA using SSSD.
In the SSSD config file i specify the groups/users that are allowed to access the server.
When setting up SSSD some changes on the pam services occurs. these changes do not allow the required behavior the way it is now as when i allow just a certain ldap user to access the server, he will just be able to access. So i needed to re-declare the pam.sshd module and add SSSD modules to the PAM configuration as specified in RedHat [documentation](https://access.redhat.com/documentation/en-US/Red_Hat_Enterprise_Linux/5/html/Deployment_Guide/Configuration_Options-PAM_Configuration_Options.html) (Check 4. ).
re-declaring the module is obviously not good practice so the option I am asking you to include will allows to include SSSD module in pam the way as Redhat specified if set to true or keep it as it is if it is false (the default state).
Please let me know if you need any further explanation or if i can improve my pull request as it is my first time contributing to an open source project :) .

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31969
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

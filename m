From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 27 May 2026 16:00:48 +0000
Message-ID: <524904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260527160048.aPLMbXMI-mfS26PJAc-bdSR3TSNNq3XOtFo7sCDVzyo@z>

The `pam_unix` module unconditionally relies on a helper binary, `unix_chkpwd`, to read "shadow password" records from `/etc/shadow`.

The most important thing in a shadow password record is of course the user's hashed password, if any, but there are also several other fields, including some that can affect whether the user is allowed to log in at all.  (See the [`shadow(5)`](https://man7.org/linux/man-pages/man5/shadow.5.html) manpage for full detail.)  Therefore, unless the system’s PAM configuration has been radically modified, `unix_chkpwd` is needed *even if* access to accounts is entirely via means other than passwords (e.g. SSH key only).

However, `unix_chkpwd` does not need to be installed setuid root.  The only special privileges it needs are the ability to read `/etc/shadow` and the ability to write audit logs.  This can be expressed using capability bits: `CAP_DAC_READ_SEARCH` + `CAP_AUDIT_WRITE` is sufficient.  Make that change to the wrapper configuration.

(`CAP_DAC_READ_SEARCH` gives read access to *all files on the system*, which is still a lot more than what’s *necessary*, but substantially narrower than full root privileges.  One could instead make `/etc/shadow` group-readable and have `unix_chkpwd` be setgid to the relevant group, but that wouldn’t be a two-line change anymore.)

(This is an updated version of #523099. I regret the churn; I did not realize that renaming a branch would close the PR associated with it. All review comments from #523099 have been addressed and the branch has been updated to latest staging-nixos.)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524904
base-commit: 98565325c859e324ee385cb022597b2698c96c79

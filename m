From: "cklin" <cklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Wed, 02 Nov 2016 04:42:32 +0000
Message-ID: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072
X-GitHub-Login: cklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enable timely, hassle-free updates for packages based on Debian-compatible binary packages.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


This patch implements fetchapt, a function that fetches
Debian-compatible binary packages from an APT repository. It also
updates the google-chrome package to use fetchapt.

fetchapt is designed to replace fetchurl when interacting with an APT
repository. Using fetchurl for this purpose requires specifying package
versions and hash values, which inconveniences maintainers (who need to
update the package file periodically) and users (who need wait longer to
see new versions in nixpkgs). The problem is particularly serious for
packages like google-chrome, which regularly releases new versions with
security fixes.

fetchapt does not require maintainers to specify package versions and
hash values; instead it extracts both from APT repository metadata. It
allows nixpkgs users to receive timely updates (i.e., as soon as they
become available on the APT repository) without constant churn on the
nixpkgs package definition.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20072
base-commit: 1ec0855c20ccd4f08c78e1e47049d282508f4969

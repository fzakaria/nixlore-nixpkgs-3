From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Thu, 07 Feb 2019 21:05:24 +0000
Message-ID: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to use a password manager that I could access anywhere and that would allow me to share passwords with others, but I only wanted to use something that I could host myself, which the Rust implementation of the Bitwarden server API nicely supports. I have had multiple requests on the IRC to make this PR, which I now finally am able to do after managing to package the Bitwarden Web Vault after multiple failed attempts.

This PR is using an outdated version of `bitwarden_rs`, the version I have been using on my server for several months, because the newer versions require a version of the Rust compiler > 1.31, but since I do not know how long it will take for a newer version to be ready, and 19.03 is around the corner, I thought it best to submit it under this outdated version that I at least know works for sure. I made the module so that it defines the options for all versions between 1.4 and 1.7 (not yet released), so that its easy to update `bitwarden_rs` when it can be updated.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55413
base-commit: 16fe069ef56235ced93c79e832828770bbbd2ef2

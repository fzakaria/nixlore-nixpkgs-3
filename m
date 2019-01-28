From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: allow configuring credential.helper for private git repos
Date: Mon, 28 Jan 2019 18:11:25 +0000
Message-ID: <54826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54826
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running something like this:

    $ export NIX_PREFETCH_GIT_CREDENTIAL_HELPER="netrc -f $HOME/.netrc"
    $ nix-build -A something-with-private-git-repo

such that fetchgit can obtain credentials to a private git
repository. Tested successfully on darwin with GitHub using an API key
password to fetch a private repo over https. See gitcredentials [1].

Alternative is something like fetchgitPrivate [2] which requires SSH keys.

[1] https://git-scm.com/docs/gitcredentials
[2] https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/private.nix

###### Motivation for this change

Want to fetch private git repositories over https using username/password (rather than ssh keys).

Seeking feedback on this approach.

This probably requires mass rebuild...?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54826
base-commit: bafa7b0c03be06933efcadcd2e0300d470a8911e

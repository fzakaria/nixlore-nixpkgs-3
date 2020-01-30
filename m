From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 05:17:19 +0000
Message-ID: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR continues the work done in #60788 by @petabyteboy, and adds these improvements:

- Add a shell script to set up the environment variables for `tootctl`.
- Make database setup work correctly with Mastodon 3.0.1.
- Allow database and SMTP passwords to contain spaces.
- Improve descriptions of module options.
- Make `pkgs.mastodon.override { ... }` work to build forks of Mastodon.
- Add a `package` option to the service module.
- Borrow a fix from #76765 to make the package work with rubygems 3.1.2.
- Remove the `import <nixpkgs>` from the source expression.
- Make the update script work, and add a derivation for it.
- Add documentation.

Things that could still be improved:

- [ ] Investigate if it makes sense to allow building, enabling and disabling the three services (web, sidekiq and streaming) separately, similar to the kubernetes module.
- [ ] Add more advanced options, i.e. the number of sidekiq threads, support for S3 storage backend, ...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78810
base-commit: 4cba5d3a5123338c2ef89e66908c350f6837f30d

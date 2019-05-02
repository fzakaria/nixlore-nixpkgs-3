From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add mastodon package and module
Date: Thu, 02 May 2019 18:37:43 +0000
Message-ID: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This module can already be used to set up a fully functional mastodon instance, but there is still a lot to do:

- [x] Discuss if moretea/yarn2nix should be added to nixpkgs again
- [x] Don't force users to store secrets in nix store
- [x] Improve documentation of module options
- [x] Add mastodon user and group ids
- [x] Add meta information to the mastodon package
- [ ] Investigate if it makes sense to allow enabling and disabling the three services seperately, similar to the kubernetes module

Some things would be nice to have but are not strictly required for a first version in my opinion:

- [x] Write some tests
- [ ] Investigate if building streaming, sidekiq and web services seperately would be possible and advantageous
- [ ] Add more advanced options, i.e. the number of sidekiq threads, support for S3 storage backend, ...
- [x] Package mastodon tools like tootctl in a way that makes them easy to use

Any feedback is appreciated :-)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60788
base-commit: 86ed15dcce7de9c9cac5755663b622142a89d76d

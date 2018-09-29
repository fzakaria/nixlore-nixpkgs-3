From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 11:57:03 +0000
Message-ID: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Coming off of discussion on #47310.

I originally tried to use the `Gemfile` direct from the vagrant repo, but that uses `gemspec` to include dependencies. Our ruby infrastructure doesn't support gemspec right now, and it would be painful to support, as the `vagrant.spec` is dynamic and requires files from the Vagrant git repo to exist, all for metadata that we don't care about.

I'm no Ruby expert and the current vagrant setup is definitely a hack (it should probably use `bundlerApp` for example), but it manages to avoid bundler blowing up at runtime when it tries to validate the Gemfile/Gemfile.lock and don't involve too much manual effort at version update time. Since the Gemfile/Gemfile.lock don't seem to matter, just set them to empty files, as vagrant should only be used as an executable and not a library anyways.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @Mic92 @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47519
base-commit: 3f98dd18cafcd068bb2fb181f53212b07064aa36

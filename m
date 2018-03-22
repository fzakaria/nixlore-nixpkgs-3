From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bundler 1.14.6 -> 1.16.1
Date: Thu, 22 Mar 2018 06:57:32 +0000
Message-ID: <37611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37611
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was trying to use `vagrant plugin install vagrant-aws` which was failing with:
```
Installing the 'vagrant-aws' plugin. This can take a few minutes...
Bundler, the underlying system Vagrant uses to install plugins,
reported an error. The error is shown below. These errors are usually
caused by misconfigured plugin installations or transient network
issues. The error from Bundler is:

conflicting dependencies bundler (= 1.14.6) and bundler (= 1.16.1)
  Activated bundler-1.16.1
  which does not match conflicting dependency (= 1.14.6)

  Conflicting dependency chains:
    bundler (= 1.16.1), 1.16.1 activated

  versus:
    bundler (= 1.14.6)

  Gems matching bundler (= 1.14.6):
    bundler-1.14.6
```
###### Things done
I used bundix to create a new gemset.nix and then updated the version of bundler to match what I think ruby expects:
```
$ git clone git@github.com:hashicorp/vagrant.git
$ cd vagrant
$ bundix -l
$ cp gemset.nix /path/to/nixpkgs/pkgs/development/tools/vagrant
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37611
base-commit: f7397f21ab841955eb277919f19035cbc336e88b

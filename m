From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ruby.dev
Date: Tue, 01 Mar 2016 20:10:40 +0000
Message-ID: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The idea is to bundle ruby, rubygems, bundler and bundix together. I was
having issues where bundler was installed with ruby 2.3.0 and I wanted to use
ruby 2.0.0. I also think that bundix's behaviour might change depending on the bundler version (?).

With this change all the developer has to do is install `ruby_2_0_0.dev`
either in his environment or in a nix-shell to get the proper tooling.

This needs testing, especially in regards to rubygems, I think the one shipped with ruby is picked-up and we might want to install it directly into the ruby derivation (?).

It also means that bundix needs to work with all the ruby version that we ship, is this a bad idea ?

cc @cstrahan , @manveru

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13601
base-commit: 71655b0b6946ce98014767957161f93cd69b557d

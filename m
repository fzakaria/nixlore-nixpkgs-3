From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] collectd: patch deprecated usage of readdir_r()
Date: Sun, 25 Sep 2016 17:18:26 +0000
Message-ID: <18956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18956
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On a nixpkgs pulled yesterday, usage of `readdir_r()` in collectd was considered a compiler error, due to a combination of -Werror and the recent deprecation of `readdir_r()`.

This patch refactors the call site to use `readdir()`.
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have _not_ sent this patch upstream yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18956
base-commit: 9263ad3ff8236492e25453652942860c7ad88e7f

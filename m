From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maphosts: init at 1.1.1
Date: Wed, 29 Jun 2016 11:38:27 +0000
Message-ID: <16594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16594
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the [maphosts package](https://github.com/mpscholten/maphosts).

Open question:
- I was following the wiki page on how to bundle a ruby gem. The issue is that when installing the `maphosts` package, it will also provide a `bundler` binary. E.g. `jekyll` does the same. So when installing `jekyll` and `maphosts` you will have a conflict because both packages provide bundler. So how should this be handled? IMO no ruby package should provide the `bundler` binary by default.
- Is it ok if  I add myself as a maintainer of the package? Did not found any documentation on this :)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16594
base-commit: e2c19267586eb973adcc9fc6516dbd28397d87ba

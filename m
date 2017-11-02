From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpPackages.apcu: 5.1.2 -> 5.1.8 and enable tests
Date: Thu, 02 Nov 2017 20:22:45 +0000
Message-ID: <31153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31153
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #30734 - 5.1.2 segfaults

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm using a multi-user setup on Ubuntu Xenial at the moment, and getting this when I enable sandboxing (considering I just changed the version, I wouldn't expect this to be a result of my change):

```
/nix/store/dkrn0k8hxqcdk0bmap3dx41ln0y5cvrf-php-7.0.24-dev/bin/phpize: /nix/store/463g7ww3vdy5bkrl5ycvlqfnxfsz4q76-autoconf-2.69/bin/autoconf: /bin/sh: bad interpreter: No such file or directory
```

I'm also not sure how to get the alternate, shorter sha256 - I tried using the one from the source folder in /nix/store but it was much shorter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31153
base-commit: e080b87b26812e43e39be51fcd1281c63c5491a6

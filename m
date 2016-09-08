From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: help weechat find nix's python on darwin
Date: Thu, 08 Sep 2016 08:57:19 +0000
Message-ID: <18421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18421
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current nix expression for weechat doesn't build on OS X. Adding the flag that @tfheen found in #13032 resolves this issue. This was also discussed in #9156 as well.

I am not sure if this is the most "correct" way to do that, but putting the Cmake flag behind an stedenv.isDarwin makes it build with no apparent issues in the build process. There are some issues I have encountered with the binary but these are due to upstream issues with guile on OS X and some unrelated issues with SSL certificates.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/18421
base-commit: f4c233929baee13b4af0237aa49e6e9521f3dfda

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xchm: 1.23 -> 1.30
Date: Wed, 11 Sep 2019 21:39:32 +0000
Message-ID: <68523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68523
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- 2019-02-24: [xCHM has moved to GitHub](https://sourceforge.net/p/xchm/news/2019/02/xchm-has-moved-to-github/)
- [xCHM 1.26](https://github.com/rzvncj/xCHM/releases/tag/1.26): wxWidgets 3.0 or newer is now required

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/ygfp60ljxslzxr5sjwarzw5h9k2vhh58-xchm-1.23
/nix/store/ygfp60ljxslzxr5sjwarzw5h9k2vhh58-xchm-1.23	 298.9M
$ nix path-info -Sh /nix/store/ylkfmgvkii8f945z34pip5a59y6n4har-xchm-1.30/
/nix/store/ylkfmgvkii8f945z34pip5a59y6n4har-xchm-1.30	 166.8M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68523
base-commit: 2e47cb88ea081af47df986f17df341ac0265a8a4

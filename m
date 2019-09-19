From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beets: 1.4.7 -> 1.4.9
Date: Thu, 19 Sep 2019 01:33:53 +0000
Message-ID: <69067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69067
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I just want to be able to update gmusicapi to 12.1.1 (which breaks beets).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @aszlig @domenkozar @pjones

**Note** that I think I need help with https://github.com/beetbox/beets/blob/master/docs/plugins/loadext.rst . I have no idea what to do. The package builds without having to add those icu deps.

❯ nix path-info -S /nix/store/nh7cxg3yv8mw1ar6jrn8mv91qhv192jz-beets-1.4.7
/nix/store/nh7cxg3yv8mw1ar6jrn8mv91qhv192jz-beets-1.4.7	  809106272

❯ nix path-info -S /nix/store/07ai6p8hrc9mapy95w7yb0zxpsi3hizi-beets-1.4.9
/nix/store/07ai6p8hrc9mapy95w7yb0zxpsi3hizi-beets-1.4.9	  809232656

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69067
base-commit: 2c46706b45c411e43ec4dacfe38a3cead24ef8b1

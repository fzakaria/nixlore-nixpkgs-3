From: "strout" <strout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cnijfilter2: specify --datadir for cnijlgmon3
Date: Tue, 28 Nov 2017 17:29:16 +0000
Message-ID: <32144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32144
X-GitHub-Login: strout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If --datadir is not given, it uses '${datarootdir}/cnijlgmon3',
with the unsubstituted variable.

###### Motivation for this change

I have a Canon MG5620 printer which could not print using the cnijfilter2 cups driver. I found that the cnijlgmon3 program was looking for its resource file in the literal `${datarootdir}/cnijlgmon3` directory, which doesn't exist, instead of `$out/share/cnijlgmon3` where the file exists.

By supplying an appropriate `--datadir` argument during the build, `cnijlgmon3` finds its resource file, and I can print.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32144
base-commit: 2e55aec9d790cd744074fe56651f094a09695f66

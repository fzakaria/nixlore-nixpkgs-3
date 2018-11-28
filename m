From: "DevElCuy" <DevElCuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 03:43:31 +0000
Message-ID: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update palemoon to latest releases, which includes security updates. I reported this as an issue as well (#51160).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I changed the compile settings according to: http://developer.palemoon.org/Developer_Guide:Build_Instructions/Pale_Moon/Linux. I don't know what to do with this:
`mk_add_options MOZ_OBJDIR=/home/$USER/pmbuild/`, so I removed it, also, I guess that the following options should be reviewed carefully:
```
ac_add_options --enable-official-branding
export MOZILLA_OFFICIAL=1
```

Also, I don't know what is the right way to add gconf-2.0 as dependency, in my local I add this: `pkgs.gnome.Gconf` but inside buildInputs, otherwise nix-build can't find it.

Finally, compilation never finished because it was too much for my old laptop.

closes #51160

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51161
base-commit: f5665832ecc7846e00aa699b3d0a167c73db27d9

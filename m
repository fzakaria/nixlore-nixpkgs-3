From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Sat, 17 Feb 2018 11:21:48 +0000
Message-ID: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tcl/tk were out of date. Also, I tried to compile something with `gcc -ltcl
-ltk` and it complained about not being able to find those libraries - turns
out, the symlinks for them are never made, so I had to use `gcc -ltcl8.6
-ltk8.6`. Most distros make these themselves, so I added another line.

There seems to be some oddness with the sha256 sum - the package built
successfully even when I forgot to update it (it's up to date in this commit); I
don't know what's going on here, but someone more experienced than me should
probably check it out.

I also enabled the `--enable-64bit` flag; this is probably not contentious, I
just saw that other distros were doing it too.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35069
base-commit: 635011f219b0084279242dc664ce7efed5f30b24

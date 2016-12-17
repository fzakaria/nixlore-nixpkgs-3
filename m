From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update DOOM forks, remove top-level fmod
Date: Sat, 17 Dec 2016 12:49:14 +0000
Message-ID: <21231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21231
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Main motivation: remove FMOD from nixpkgs as it's difficult to obtain nowadays (see https://github.com/NixOS/nixpkgs/issues/10213).

This has extended to also generally improve our DOOM packages:
1. Update them to have OpenAL as an alternative to FMOD;
2. Fix FluidSynth support;
3. Add system libraries instead of bundled ones;
3. Less hacky way for them to find .pk3 files.

Unfortunately, Zandronum hasn't updated and still requires FMOD; however, they host their specific FMOD version on their website, so I made it an internal Zandronum package.

Fixes #10213.

As a side patch, `p7zip` now has a setup hook to automatically extract `.7z` archives; this shouldn't break anything AFAICS and is a small change so I've incorporated it here (because `zdoom` is distributed as `.7z` archive).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21231
base-commit: 096e8ab45f817db41bd5d50352c901c73843af2e

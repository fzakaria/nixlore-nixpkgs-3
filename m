From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add 4 companion apps for applications/audio/fldigi
Date: Tue, 02 Oct 2018 19:22:25 +0000
Message-ID: <47677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47677
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are many companion apps to 'fldigi' missing from nixpkgs. http://www.w1hkj.com/

This app is not really "audio" but rather is a digital communication platform primarily used for ham radio. The companion apps are external to fldigi but integrate into fldigi in the preferences.

![2018-10-02-091644_1920x1080_scrot](https://user-images.githubusercontent.com/447/46371572-6034de80-c624-11e8-8acb-507233aa926c.png)

Side comment: nixpkgs really needs a "ham radio" section in the package tree (not unlike applications/science). There are a ton of ham radio apps. Debian even has a dedicated distro/flavor for hams. Some of the existing ham apps are in "misc" and some in "audio" right now on nixpkgs. Just for now I put these fldigi apps in "misc" along side WSJTX because they are definitely not 'audio' apps.

This is my first P/R to nixpkgs so please tell me all things I need to do to correctly get this finished. I see a big checklist below but all I've done is create the packages and use them on my nixos machine for a few days. They work on Nixos and aren't complicated packages. I imagine they'd work anywhere that fldigi works.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47677
base-commit: 67f58eee5ee8d21ccd914fbcde18e1be146dd490

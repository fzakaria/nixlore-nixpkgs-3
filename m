From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Wed, 12 Apr 2017 08:10:15 +0000
Message-ID: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This switches pinentry_mac over to xcbuild.

Sadly, pinentry_mac does not work out of the box. I've had to make a few changes for it to compile:

- Update .xib to newer Xcode
- Remove passphrase formatter (see issue Microsoft/winobjc#2501)
- Update to 10.10 MacOS SDK (we don't support older SDKs like Xcode does)
- Disable ARC features (seems to be related to 10.10 SDK)
- Removed .pch (see issue facebook/xcbuild#244)

This PR adds a couple of new packages too:

- [plist-cpp](https://github.com/microsoft/plist-cpp)
- [nsplist](https://github.com/microsoft/nsplist)
- [xib2nib](https://github.com/matthewbauer/xib2nib) (based off of [WinObjC](https://github.com/microsoft/WinObjC))

Each of these packages needs some changes to get working from MSVSC to NixPkgs, so I'm going to try to work to get those changes include so we have legitimate versioning.

I'll try to clean this PR up in the coming, but right now it works as is.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24838
base-commit: ffa2bc2382a82994755c60f8bab1193dc62fd3fa

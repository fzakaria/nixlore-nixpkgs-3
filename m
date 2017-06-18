From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdesktop: 1.0.27 -> 1.1.7
Date: Sun, 18 Jun 2017 09:18:35 +0000
Message-ID: <26690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26690
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done
Now using gcc6 as per official recommendation, and some pushd/popd magic to apply a patch that's not supposed to be applied from root. Do tell if there's a better way to do that.
Also, GYP_DEFINES didn't look like they were being used, since compilation was failing at some doUpdateCheck invocation (which is supposed to be disabled), so I copied the `-Dbuild_defines=${GYP_DEFINES}` line from Arch's PKGBUILD and is now working.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26690
base-commit: 3e430a8ee55813f5d2b128316bf599924f084908

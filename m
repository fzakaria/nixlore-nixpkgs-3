From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Restore Chromium update in release-17.03, fix beta build
Date: Fri, 11 Aug 2017 19:11:37 +0000
Message-ID: <28170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28170
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Chromium is out of date in 17.03 release branch. Reverts reversion of updates and fixes beta build error.

I tested the beta (60) version which had the build error and it builds and seems to run fine. I didn't test the stable (59) version, presumably the submitter of the original update already tested that.

By the way, I don't think a build error in beta or stable warrants reverting updates as long as the stable version works. I would even question the need to maintain beta and dev builds considering the long build time; that triplicates the already huge time it takes to test before submitting a pull request.

/cc @globin 

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28170
base-commit: f40bd007d40bc6d55946e5582a8a7b2521e5b867

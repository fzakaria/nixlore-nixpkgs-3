From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt58: init at 5.8.0
Date: Fri, 10 Mar 2017 12:32:56 +0000
Message-ID: <23707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23707
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the -largefiles flag as it's no longer used, the configure scripts were rewritten for qt 5.8. This also means that the iconv flag was removed, as you can only pick icu or iconv now.

I made sure that the qtweb fixes recently introduced were pulled in, and also updated the instructions from 5.7 seeing as they were outdated (5.6 had the correct instructions)

Would like to run this through a full test with nox-review, but I keep hitting unrelated build issues in the tree.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/23707
base-commit: 76836ee2c7e127d632018ff6a8a4c4d063806716

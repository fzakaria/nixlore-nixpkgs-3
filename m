From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Introduce concept of NixOS support states
Date: Tue, 07 Mar 2017 11:11:45 +0000
Message-ID: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each NixOS branch will have a .version-state.nix file, which will have an attribute "state" that is either set to "supported", "deprecated" or "unsupported".

If the state is not equal to "supported", a warning will be generated during the building of a system configuration.

Optionally, it can include a "description" attribute that can be used to communicate extra information to the end user, such as how (s)he should upgrade to the newer release.

###### Motivation for this change
See #22096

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The warnings / state part as discussed in #22096

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23590
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

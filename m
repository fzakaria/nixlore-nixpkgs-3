From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musl: 1.1.11 -> 1.1.15, add security patch.
Date: Fri, 09 Dec 2016 18:31:59 +0000
Message-ID: <21023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21023
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest (Aug 2015 -> July 2016), and apply recommended upstream patch for security issue present in all versions.

(see http://www.openwall.com/lists/oss-security/2016/10/19/1 for more information)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


I did test using nox-review but it only built the musl package.  I'm not sure if there are more useful things to check that use musl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21023
base-commit: e54650e92a4cd7dd578d514eca1a7300e06944d7

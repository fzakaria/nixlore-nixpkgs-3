From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hwdata: Use content-addressed source file; previous source tarball changed contents
Date: Tue, 28 Mar 2017 21:22:01 +0000
Message-ID: <24422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24422
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a merge from master.

(cherry picked from commit 00f16e3d7c4239bcb4c0b55302e4956adf69d691)

###### Motivation for this change
Source tarball https://git.fedorahosted.org/cgit/hwdata.git/snapshot/hwdata-0.291.tar.xz changed contents, which has rendered this package unbuildable. This change switches the source tarball URL to a content-addressed mirror instead, which will probably and hopefully be more stable.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24422
base-commit: 4da11d7c9b7ed59b5acb19dd6ba335aef113db94

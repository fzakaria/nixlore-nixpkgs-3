From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix service: try to downgrade schema
Date: Thu, 23 Feb 2017 18:03:14 +0000
Message-ID: <23117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23117
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Support downgrading Nix, for example `nixUnstable` to `nixStable`. This is a bit flaky now and I'm open to suggestions on how to make this better. Concurrent access is also a potential problem, although if it goes through daemon it is okay -- bad things will happen only if someone uses Nix with `NIX_REMOTE=` concurrently with this script. I've tested it by going to `nixUnstable` and back.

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

Prior discussion: https://github.com/NixOS/nixpkgs/issues/23107#issuecomment-282041214
cc @vcunat (potentially interested)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23117
base-commit: 4730993ca6c7140050784df77850fa1e6e4ee52a

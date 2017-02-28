From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update and improve Mono
Date: Tue, 28 Feb 2017 20:43:39 +0000
Message-ID: <23295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23295
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Update Mono and add more system libraries;
* Drop old versions of Mono as they are unused throughout the tree;
* Add a headless version with a much smaller closure;
* Build previously prebuilt parts of Mono from source.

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

I'll try to upstream `use-dllmap-everywhere.patch`. See https://github.com/mono/mono/pull/4451.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23295
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] SpiderMonkey cleanup
Date: Sun, 20 Nov 2016 20:44:54 +0000
Message-ID: <20586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20586
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As happens to me regularly, the main motivation was to update a game (0 A.D.) ^_^. However, SpiderMonkey seemed a mess to me for some time and this is a good excuse to clean it up.

Different SpiderMonkey versions are basically different libraries (it's a rare case when something is compatible between different versions from what I see), so I removed the default `spidermonkey` attribute and assigned them individually to packages. Also this updates a version that polkit uses to one that is used by Arch.

Another change is that more system libraries are now used instead of bundled ones for SpiderMonkey.

I've tested that individual packages build and run fine, and tested the game, too. My system also runs okay with this (hence, polkit is fine). I haven't tested build of all affected packages.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20586
base-commit: 0c6b3a3647fdc604ebfcce7091103d6deb0e9fc9

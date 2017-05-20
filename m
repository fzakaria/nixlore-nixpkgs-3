From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] chromium: 57.0.2987.133 -> 58.0.3029.110 + build fixes
Date: Sat, 20 May 2017 14:17:13 +0000
Message-ID: <25940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25940
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Security upgrades.

###### Things done

Updated versions and fixed the build for linux x86-64

Unfortunately, there were two build breakages from 57 -> 58.

One of them is about the bootstrapped `gn`, built during chromium's build. The following patch is needed, until the fix in master has come downstream to stable: https://github.com/NixOS/nixpkgs/commit/bafcf4226ead4a6bdc5d652164e4d18509af35a7

The other one is about nodejs, which is used during the build to generate stuff. There is a script to download `.../bin/node` but it doesn't seem to work (anymore ?) in our build. Failing to get a response from chromium devs, I just tried softlinking our node binary into the build tree and it actually works: https://github.com/NixOS/nixpkgs/commit/1fe7bd9ed6a5dd780e4991241b75fc0640576b2b
There are two open issues with this, though:
- [ ] is this solution durable?
- [ ] does the build work in linux x86-32

cc @aszlig 

- [ ] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/25940
base-commit: 9694567ac9aeafe597dc470407ce47a24f34a9b3

From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hplip: introduce nettools dependency
Date: Wed, 07 Jun 2017 05:59:21 +0000
Message-ID: <26439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26439
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to print something on a HP MFP  M477fnw and cups was producing an error. Digging through the logs revealed a failing call to hostname, which is part of nettools.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26439
base-commit: 110e03897f3d6cea7bf3c8a64596b63ab67652a2

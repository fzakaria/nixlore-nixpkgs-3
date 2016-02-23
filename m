From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelf: fix syntax error during bootstrap
Date: Tue, 23 Feb 2016 16:57:35 +0000
Message-ID: <13395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13395
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested via `nix.useChroot`.
- [ ] Built on platform(s): nixos, linux-x86_64
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes regression after d71a4851e8a2ef52f6d806d65822290cdbae8804 on staging

To explain better: early in the bootstrap, the script is evaluated with `sh` instead of bash, and it fails evaluating the script on the `< <(find)` syntax. I don't believe that the script is actually used at that stage so we can keep all the bashism. This change just tries to make the `sh` parser happy.

/cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13395
base-commit: f05bc0444aac0fe5643254a07b15e7141b5e3146

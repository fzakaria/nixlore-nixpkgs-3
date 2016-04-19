From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libcap: 2.24 -> 2.25, replace old split with multi-output
Date: Tue, 19 Apr 2016 21:36:01 +0000
Message-ID: <14835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14835
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

As there are other open PRs against master which cause mass-rebuild, I based this against master not staging.

I'm not sure about removing the old packages or leaving them as aliases so I left the edit in a separate commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14835
base-commit: 3fe746cfc2f26c9161c659305810f14f32f4b8e5

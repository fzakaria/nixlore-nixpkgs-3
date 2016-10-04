From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sddm: fix missing X server logs
Date: Tue, 04 Oct 2016 21:23:43 +0000
Message-ID: <19235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19235
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After d84741a4bfb6ed2531ec7154479c147d2c9a737c xorg logs were silently discarded, as sddm doesn't support redirecting xserver logs (we'd need `/dev/stderr` here) or talking to journal yet.
So, until sddm/sddm#539 is done as a temporary workaround we can wrap xserver called by sddm in systemd-cat.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19235
base-commit: 65aa53fbedd9782a8335c748853474cc25d87105

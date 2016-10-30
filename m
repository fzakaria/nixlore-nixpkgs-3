From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bumblebee: backport critical libkmod.patch
Date: Sun, 30 Oct 2016 19:02:13 +0000
Message-ID: <20003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20003
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport [change](https://github.com/Bumblebee-Project/Bumblebee/pull/762) which replaces modprobe execution with libkmod2 library calls. This is a must for anyone who has an issue where Bumblebee can't disable discrete graphics card. Was already backported into [Debian](http://metadata.ftp-master.debian.org/changelogs/main/b/bumblebee/bumblebee_3.2.1-13_changelog)
###### Things done
- [ ] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/20003
base-commit: 822f480922fe2a0a38bc9de429cb2457b2eda96f

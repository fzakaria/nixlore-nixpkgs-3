From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prosody: Revert 4a7d31a
Date: Fri, 08 Jul 2016 12:41:18 +0000
Message-ID: <16796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16796
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

4a7d31a392d78a8afc4a2d78d73dc5c789a602e8 broke `prosodyctl` due to unquoted `?` in the filenames (used as a placeholder by lua) get interpreted as glob-patterns
###### Things done

This commit reverts 4a7d31a392d78a8afc4a2d78d73dc5c789a602e8 on `pkgs/servers/xmpp/prosody/default.nix` to address this
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16796
base-commit: f313f9356c380c7613ab4597562412e92c0bdbd1

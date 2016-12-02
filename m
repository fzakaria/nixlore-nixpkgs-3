From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nautilus: 3.20.2 -> 3.20.3
Date: Fri, 02 Dec 2016 09:21:39 +0000
Message-ID: <20851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20851
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The 3.20.2 release of nautilus made the gnome-shell search provider being recursive. This behaviour is really annoying when you have a home directory with a lot of files because the search eats 100% CPU and there is no way to stop it. The new release of nautilus reverts to the old behaviour of not being recursive. See [this email](https://mail.gnome.org/archives/commits-list/2016-August/msg08078.html) for further informations.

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20851
base-commit: acddb5d36745d06b608e71b098ad90d625e9cd5a

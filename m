From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhparams module: initialize
Date: Fri, 10 Feb 2017 17:39:57 +0000
Message-ID: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Generating per-computer Diffie-Hellman parameters is both something advisable in security, and something that is slow and painful to do by hand.

This also fixes https://github.com/NixOS/nixpkgs/issues/22632

###### Things done

- [ ] Tested using sandboxing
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

(Most checkboxes just don't apply to this module-only PR)

Hope this helps!
Leo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22634
base-commit: 19a302f6f6fef39b466e66a5fabf99e62363bf05

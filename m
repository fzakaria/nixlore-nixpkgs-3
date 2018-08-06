From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] crispy-doom: init at 5.2
Date: Mon, 06 Aug 2018 06:30:10 +0000
Message-ID: <44536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44536
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Crispy doom is enhanced version of chocolate doom (which in turn is a sourceport of doom). Some of it's features are optionally doubling the original resolution from 320x200 to 640x400, removing or raising static limits set by the original game, and adding compatibility for the "Doom Classic" WADs shipped with the "Doom 3: BFG Edition", especially the "No Rest For The Living" episode shipped in the NERVE.WAD file.

Nixos already has chocolate doom so the port was pretty straight-forward from that. Some people would probably enjoy the features of this sourceport, the more the merrier IMO.

Also, there is a comment remaining from chocolate-doom that hydra darwin times out, I don't know if this is still true but I left the comment because this package is similar to chocolate doom so it's probably true. Someone might want to re-test this.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44536
base-commit: 4c45016c29ef79afde4e0b34adb94495cc1ca292

From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] thelounge: init at 3.0.1
Date: Thu, 13 Dec 2018 15:47:27 +0000
Message-ID: <51947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[The Lounge](https://github.com/thelounge/thelounge) is the official and community-managed fork of Shout - _The self-hosted web IRC client_.
The main motivation for inclusion to nixpkgs is that I don't really know how to maintain packages out-of-tree `(:`

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've been running this for a few days.

A few things to consider:

- The service should be compatible with the soon-to-be-released `v3.0` of The Lounge. The update to `v3` might happen during unrelated rebuilds of `nodePackages` because the version is not pinned. Not sure if that's ideal. It's in line with `shout` package though.
- ~User-management for private instances is not (yet?) handled by this PR. It might be useful to include a script that sets `THELOUNGE_HOME` and invokes the `thelounge` binary as the `thelounge` user.~
- The `shout` package and service should probably be marked as deprecated or for removal. Is there a standard way to do this?
- There might be a more canonical way to handle mostly-known config options.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51947
base-commit: d54e52276bc381fd7093d44884fe4c6ad9629ad6

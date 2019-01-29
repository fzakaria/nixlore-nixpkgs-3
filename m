From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openra: updated engines and mods
Date: Tue, 29 Jan 2019 00:40:52 +0000
Message-ID: <54858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54858
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The bleed version of OpenRA had the wrong hash and most mods have had updates. The Zenity error now shows actual newlines rather than \n. Mods have been updated automatically with a script, which is included in the PR.

Update 2: Downgraded `kknd` to a older commit and upgraded `dr` to an even newer commit to make them both work. They should now all run.
Update: @fusion809 tested them and found that only `kknd` and `dr` need fixing.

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54858
base-commit: 18ad447b6fdfffaf461bc3a8192e71a0b839ef83

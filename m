From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos config: Add environment.xdg.mimeTypes
Date: Tue, 13 Sep 2016 07:40:10 +0000
Message-ID: <18551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18551
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Initial work for #18422, "XDG Configuration / Declarative Mime Types"

Notes: 
- The perl script is terrible, and the XML that is created is poorly formatted (but valid XML).
- This doesn't (yet) help package maintainers who want to declare their own custom mimeTypes within `mkDerivation`. I imagine that would be under `pkgs/build-support/`
- "match" is a no-op, and the "magic" section is not yet implemented.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/18551
base-commit: deb59785b080ee720ba30d7add66013aec3e4930

From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] openra: 20141029 -> 20151224
Date: Sun, 01 May 2016 01:53:41 +0000
Message-ID: <15129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15129
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- I can't run this in in fullscreen or pseudofullscreen, but from searching the problem and running the previous version it doesn't seem related to the update. Would be nice if someone build it and checked if it's specific to my setup or not.
- The geolite database this requires will be updated at some point, breaking the hash. I can't think of a proper fix, except maybe making a mirror with dates.
- Technically, upstream asks for NewtonsoftJson 7.0.1 and not 6.0.8
- This follows #15091 
- If anyone knows of a cleaner way to do the preBuild part I'm interested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15129
base-commit: 36c4c73575837e1fc87cdee5a793000fb1af7d24

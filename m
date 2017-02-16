From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] findutils: plug memory hole in find
Date: Thu, 16 Feb 2017 03:02:53 +0000
Message-ID: <22857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22857
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Running `update-locatedb.service` has been reproducibly making my computer unusable for some time now, with the `find` utility using memory north of 12G (RES) and growing. Thankfully, someone over at the [ubuntu bug tracker](https://bugs.launchpad.net/ubuntu/+source/findutils/+bug/1364492) has already developed a fix for this memory hole and I can confirm that with it `update-locatedb` now smoothly runs in the background, with find taking no more than a couple of megs, as it should be.

I'm now running this patch as part of my `services.locate.locate` findutils, though this PR applies it to the findutils in all-packages.nix and will result in a mass-rebuild.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22857
base-commit: e962a3c95f7d3ee9226d45b9565fb702c5d82cae

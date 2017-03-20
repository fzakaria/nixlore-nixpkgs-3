From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fwknop: init at 2.6.9
Date: Mon, 20 Mar 2017 17:03:54 +0000
Message-ID: <24132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24132
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~**Please don't merge this yet (should be fine but I didn't test the final executables yet, at least not enough).**~

~(TODO: Patch `sysconfdir` and `localstatedir`.)~

###### Motivation for this change

Add a great tool for SPA (think of it as an advanced/improved version of port knocking) :smile:

Most (hopefully all) things should be ok, but since I'm still a relatively new to NixOS I thought it would be great if someone could double check it. I guess a quick look over the code/changes should be enough, I can take the responsibility for the building and final executables. Feel free to drop a note if you want to merge this (for some reason :D) if not I can merge it myself after I've finished testing the executables.

@Fuuzetsu - I guess the change for `gpgme` is ok but please let me know if I missed anything - thanks :smile:

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

- [x] (same location as e.g. fail2ban) package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on AMD64
- [x] executables tested on AMD64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] (limited to Linux (iptables) for now) `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] (no patches used) patches that are remotely available are fetched with `fetchpatch`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24132
base-commit: f9e688e8a14425c098cf1ccf4fa982750fbab676

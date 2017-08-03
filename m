From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clementine: 1.2.3 -> 1.3.1
Date: Thu, 03 Aug 2017 04:00:17 +0000
Message-ID: <27891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27891
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the clementine package to its latest version so as to get latest features. Was particularly interested in the lyrics id3tag source.

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested installing the free and unfree variants (with and without spotify). Also tested mp3 playing by adding the bad gstreamer plugin. Note that the ffmpeg plugin is not part of the V1 set of plugins. Removing it did not change anything on my side.

Some of the patches were no longer required as the changes were made upstream. The spotify blob patch was updated and a new patch was added in order to keep clementine free of the libspotify dependency.

Major change include upgrading to gstreamer V1 as was required by this version. Also added new mandatory dependencies.

Everything still works fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27891
base-commit: cd4d0c72a8fccd1e943b66afc40225105bf63b47

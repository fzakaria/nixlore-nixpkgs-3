From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 06 Jul 2016 13:05:54 +0000
Message-ID: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Android (studio) can and wants to manage  its own packages. The [current packaging approach](https://github.com/NixOS/nixpkgs/blob/e945646be3a045948801ff7262bec11a7b9315b3/pkgs/applications/editors/idea/default.nix#L13) doesn't allow such management. As a result the package is unusable (see https://github.com/NixOS/nixpkgs/issues/8650 and https://github.com/NixOS/nixpkgs/issues/14903).

@jagajaga has a [nix-shell configuration](https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-213591942), which I have adapted into a package. The quality is pretty much "work for me", but hey, it works :)

Oracle JDK is a nuisance to install (unfree and requires a manual download), but I got an [exception](https://gist.github.com/phunehehe/42c99feba91035103ae6ba14d4e0ed4d) with Open JDK and I have little clue how to continue that way.

Would this be nearly good enough to replace the current package?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16752
base-commit: 9c381612ba78454b303470d3af7918440f580420

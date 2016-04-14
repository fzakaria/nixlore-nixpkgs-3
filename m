From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add gnome shell extensions
Date: Thu, 14 Apr 2016 03:24:08 +0000
Message-ID: <14679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14679
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I'm running Nix on Arch, where Gnome 3.20 has been released, but https://extensions.gnome.org/ is being slow to update these so I wanted to package these extensions via Nix. Right now, I have a shell script that uses nix-build to make links to these in my `~/.local/share/gnome-shell/extensions` folder; in the future, I'm guessing these could be used via nixuser. I wasn't sure about a few things that I want feedback on:
- Is this the right location in the file structure to put these? Most of them work with a bunch of different Gnome3 versions.
-  How should I add these `top-level/all-packages.nix` file? I wasn't sure if they should have a prefix or something.
- @timbertson do you want to be listed as a maintainer for the impatience extension since you wrote it?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14679
base-commit: b48172ea72f9be2bae7c3a223bc83bf9088d2ec1

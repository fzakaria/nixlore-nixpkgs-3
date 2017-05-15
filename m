From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv: Fix OpenCV build on non NixOS platform
Date: Mon, 15 May 2017 20:59:38 +0000
Message-ID: <25814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25814
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #21994

I solve this issue by deleting [this paragraph](https://github.com/opencv/opencv/blob/f34b2f7b8d10271d0e16bcab174bdacd51365f4f/CMakeLists.txt#L137-L163)

To reproduce this issue, a distro which have libraries symlinked in `/lib` and `/lib64` is needed. (i.e Arch Linux)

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Edit: I forgot to put opencv in title, now fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25814
base-commit: d83f1bfed5805b7615e2c213de4fcde7313d4e1b

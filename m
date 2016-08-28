From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kindlegen: init at 2.9
Date: Sun, 28 Aug 2016 10:55:14 +0000
Message-ID: <18057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18057
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. It was missing.
2. I needed it.
3. So I added it.

I haven't tried it on macOS/Windows, so I have no clue if those work.

The Linux binary is a statically compiled behemoth and as the mac/win versions are smaller _maybe_ the are compiled differently and have runtime dependencies. 

Turns out there are some trailing space cleanups too. Those were unintentional and a consequence of `before-save-hook` in emacs.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18057
base-commit: 1a64734bc6e05a6728709be5bbacae713d5b24f3

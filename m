From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] RaspberryPi boot loader: fix booting Raspberry Pi 3
Date: Thu, 19 Jan 2017 13:34:39 +0000
Message-ID: <21988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21988
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR makes the Raspberry Pi boot loader boot the Raspberry Pi 3 correctly (apart from not generating/overwriting `/boot/config.txt`, like it would be necessary for the other Raspberry Pi models).

In addition to what was already being done for the other Raspberry Pi models, this basically just copies the .DTB files of the default installed kernel to `/boot`, and deletes any old .DTB files that could have been lying around in that directory.

I have also fixed a bug where all `/boot/old/xx-initrd` files (where `xx` is a small number between 1 and the number of system profile generations) were getting accidentally deleted after having been created.

Note that this PR does not copy old .DTB files to `/boot/old`, especially because maintaining the same deduplicating scheme seems like it would greatly complicate the code (but perhaps I am mistaken). However, there's nothing in this PR that would prevent that from being done in the future.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21988
base-commit: 805e6804b1e8ad7e91850db2bbd8d9ce7333e25d

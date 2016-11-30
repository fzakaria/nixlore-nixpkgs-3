From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 05:01:55 +0000
Message-ID: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Teensyduino is the only way to program Teensy 3.x boards. It is also the most convenient way to program for older Teensy boards.

###### Things done
Teensyduino is an add-on package that is heavily integrated with the Arduino IDE. I modified the nix expression for arduino-core to support installing Teensyduino as an option.

Teensyduino is installed exclusively through a GUI installer. The script I use was adapted from the AUR and uses xvfb to provide the GUI environment. The installer is time sensitive, but the script waits sufficiently long that it should not be a problem.

If anyone has any suggestions for a cleaner way to package this please let me know.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20807
base-commit: 85ecde87c8b5ab39ce34407b1d74ec92db784ae1

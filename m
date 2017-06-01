From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino: 1.6.12 -> 1.8.2
Date: Thu, 01 Jun 2017 05:03:50 +0000
Message-ID: <26294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26294
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1.6.12 is no longer supported by the Arduino developers.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Noteworthy changes

While making this update, I made a typo in a filename in downloads.nix, and Arduino's `build.xml` downloaded the correct file itself. In order to make sure all sources are downloaded through Nix, I added a simple patch that breaks `build.xml`'s download functionality.

I also did some investigating to try to find a way to install the Teensyduino version by some method other than running a graphical installer with `xdotool`. But what I discovered is that the graphical installer is a closed-source binary which adds more closed-source binary executables to Arduino (not just firmware). So I changed its license to unfree, and the download method (of everything) from http to https.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26294
base-commit: 634f5f0d0f680b820484baa04ff94c23786df97b

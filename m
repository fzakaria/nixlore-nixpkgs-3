From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio: 9.0 -> 10.0
Date: Thu, 02 Feb 2017 23:55:39 +0000
Message-ID: <22398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22398
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropped json_c as a dependency as it is no longer needed! The patches in the nix expression for pulseaudio 9.0 to fix testing for TLS and caps are still needed in 10.0.

10.0 introduces a bunch of fixes over 9.0 and support for hot-plugging USB audio devices with surround sound.

I have tested this on my desktop for 4 days now with no issues, using 3 different sound cards and audio input methods. However, I have yet to build everything that depends on pulseaudio.

###### Things done

- [x] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/22398
base-commit: 6b44f3523a2598b1303e0f7b26e4439b79d00380

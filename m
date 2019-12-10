From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flashplayer: 32.0.0.293 -> 32.0.0.303
Date: Tue, 10 Dec 2019 13:08:13 +0000
Message-ID: <75436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75436
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Bug fixes.

https://helpx.adobe.com/flash-player/release-note/fp_32_air_32_release_notes.html

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Only tested with `firefox-esr`, `chromium`, and standalone versions.
Firefox 71 does not recognize flash plugins. It is not shown in `about:plugins`. Neither 32.0.0.293 nor 32.0.0.303 works.  Neither `firefox-bin` nor `firefox` recognize the plugin. `firefox-esr` 68.3.0esr works fine with 32.0.0.303.
My old nix-env generation with `flashplayer` 32.0.0.270 and `firefox-bin` 70.0.1 work as expected.

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75436
base-commit: f4bedb49b767995f6dd961b41e0b0a830628620c

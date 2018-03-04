From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sun, 04 Mar 2018 13:06:23 +0000
Message-ID: <36291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36291
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hi, I ported [VCVRack ](https://vcvrack.com/), an open-source modular synthesizer, to Nixos. It is pretty cool, you should check it out. I'm open for suggestion how to improve the packaging code.

###### Things done
I created a function `vcvrackWithPlugins`, which can be found in `pkgs/applications/audio/vcvrack/default.nix` that takes a list of plugins (modules for the synthesizer) and creates derivation for VCVRack with all specified plugins.

###### Changes to nixpkgs
I had to update `rtaudio` and `rtmidi` to the latest versions. Furthermore, VCVRack depends on a not release version of GLFW, for which I created a new expressions `glfw_3_3_prerelease`. This expression can be removed after GLFW releases version 3.3.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/CC rtaudio, rtmidi maintainer: @magnetophon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36291
base-commit: a381e988babab6f22b35601dcddf91d295f7550d

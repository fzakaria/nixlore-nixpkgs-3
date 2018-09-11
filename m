From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio-modules-bt: init at unstable-2018-09-11
Date: Tue, 11 Sep 2018 02:04:45 +0000
Message-ID: <46505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46505
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I want to use LDAC

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] ~~macOS~~
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm using this way on NixOS:
```nix
  hardware.pulseaudio = {
    enable = true;
    # Replace built in pulseaudio modules with enhanced bluetooth ones
    package = with pkgs; pulseaudioFull.overrideAttrs(oldAttrs: {
      postInstall = oldAttrs.postInstall + ''

        cp -a ${pulseaudio-modules-bt}/* $out/
      '';
    });
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46505
base-commit: e8e4e9c2481f79c059d4f8400c5e707f636b5320

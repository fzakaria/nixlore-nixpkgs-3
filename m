From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: expose pepperFlash version option
Date: Thu, 05 Sep 2019 15:47:24 +0000
Message-ID: <68148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68148
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to get pepperFlash working with Chromium, but the version in 19.03 is no longer available - old versions are removed very quickly upstream. I pulled the Chromium package into an overlay and set it up this way so that I could update the flash version easily in the face of future upstream updates. With this change applied, it's possible to:

```
  nixpkgs.config.chromium = {
    enablePepperFlash = true;
    pepperFlashVersion = "...";
    pepperFlashSHA = "...";
  };
```

in order to update flash.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [?] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Chromium from 19.03 works with this change, but I have not tried it from master.

###### Notify maintainers

cc @bendlas @ivan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68148
base-commit: a7c12f59f8a4e4589cb3657b86f7221deb41cb58

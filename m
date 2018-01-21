From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: Configure aarch64 toolchain
Date: Sun, 21 Jan 2018 13:44:55 +0000
Message-ID: <34105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34105
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Running chromium on aarch64.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (aarch64 only)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

So far as I can tell, there's nothing about the build process for chromium that doesn't work on aarch64, except for the toolchain configuration. Removing the prefix makes it build and run.

After building this I noticed the following, which probably isn't having any effect.
```
      # use our own nodejs
      mkdir -p third_party/node/linux/node-linux-x64/bin
      ln -s $(which node) third_party/node/linux/node-linux-x64/bin/node
```
It took a number of days for this build, (admittedly with two cores idle, which is the default for this package). I don't know how viable it is to iterate on this, so I'm presenting it in its current state. Having the package build and run is better than not building at all, even if it's not perfect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34105
base-commit: 94276da9e98691be7d083b06301c3e434ba2cfa4

From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dolt: init at 0.12.0
Date: Sun, 15 Dec 2019 13:22:07 +0000
Message-ID: <75693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Dolt is an alpha-quality, but actively developing RDBMS with Git-like CLI and data versioning.

To make it build I added a `modRoot` argument to go-modules, to configure path to `go.mod` file.
I could do this with extra overrides, like:
```
            modConfigurePhase = ''
                runHook preConfigure

                export GOCACHE=$TMPDIR/go-cache
                export GOPATH="$TMPDIR/go"
                cd go

                runHook postConfigure
            '';
            preConfigure = ''
                cd go
            '';
```
but this is cleaner. cc @kalbasit 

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75693
base-commit: 86ed15dcce7de9c9cac5755663b622142a89d76d

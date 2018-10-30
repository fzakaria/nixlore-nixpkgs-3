From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bamf: 0.5.3 -> 2018-02-07, fix build
Date: Tue, 30 Oct 2018 15:25:17 +0000
Message-ID: <49468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49468
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Build failure.

For some reason this [check](https://git.launchpad.net/bamf/tree/configure.ac?id=1698eb9a17274ed6b26e44afdb3435885f2ab169#n113) would exit with
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/cflsc3idxizgv0047hixkph5nsb3x85v-python-2.7.15-env/lib/python2.7/site-packages/libxslt.py", line 51, in <module>
    import libxml2mod
ImportError: No module named libxml2mod
```
when `(python2.withPackages (pkgs: with pkgs; [ libxslt libxml2 ]))` in `nativeBuildInputs`.

I've also synced the version to what's being used everywhere else.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49468
base-commit: efd3f8b57ff81f263a961c740396b4eb205aa955

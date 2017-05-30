From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] TheanoWithCuda: cudnn shouldn't be optional
Date: Tue, 30 May 2017 22:17:01 +0000
Message-ID: <26263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26263
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `propagatedBuildInputs` contained `optional (cudnn != null) [ cudnn ]`.  As `optional` wraps its arguement in a list (`optionals` is intended for lists not `optional`) this changes `propagatedBuildInputs` into a nested list.

For the package itself, this appears to have no effect.  The nested list is flattened and it produces the exact same derivation.  When used with `withPackages`, however, nested values do not get flattened.  Instead they are just silently dropped.

Before this change

```bash
fgrep -q cudnn  $(nix-instantiate -E '(import ./. {}).python27Packages.TheanoWithCuda' && echo present || echo not present
```
```
present
```
```bash
fgrep -q cudnn  $(nix-instantiate -E '(import ./. {}).python27.withPackages (ppkgs: [ppkgs.TheanoWithCuda])') && echo present || echo not present
```
```
not present
```

After this change

```bash
fgrep -q cudnn  $(nix-instantiate -E '(import ./. {}).python27Packages.TheanoWithCuda' && echo present || echo not present
```
```
present
```
```bash
fgrep -q cudnn  $(nix-instantiate -E '(import ./. {}).python27.withPackages (ppkgs: [ppkgs.TheanoWithCuda])') && echo present || echo not present
```
```
present
```

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26263
base-commit: f16a9f694e97db99c7a26cb5c2de3df343f82efb

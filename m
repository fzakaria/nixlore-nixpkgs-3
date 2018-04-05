From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bazel can't find ar
Date: Thu, 05 Apr 2018 15:17:51 +0000
Message-ID: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bazel builds are failing for me with the latest version (`0.11.1`) installed from nixpkgs `HEAD`. I also had the same issue with `0.10.1`

### Steps to reproduce

```
git clone git@github.com:tweag/rules_haskell_examples.git
cd rules_haskell_examples
bazel build //vector
...
ERROR: /home/ben/dev/haskell/rules_haskell_examples/vector/BUILD:12:1: SkylarkAction vector/libHSvector-1.0.0.a failed (Exit 1)
src/main/tools/process-wrapper-legacy.cc:58: "execvp(/usr/bin/ar, ...)": No such file or directory
Target //vector:vector failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 11.966s, Critical Path: 9.34s
FAILED: Build did NOT complete successfully
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
⇒  nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/nhfgv0xxi9shl5lvl9jaf11vmm9zkv42-nix-info
fetching path ‘/nix/store/nhfgv0xxi9shl5lvl9jaf11vmm9zkv42-nix-info’...

*** Downloading ‘http://cache.nixos.org/nar/0m0hkzniw91kgh4vciarl0332phi8hzljw8n91548hkmghm1b305.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/nhfgv0xxi9shl5lvl9jaf11vmm9zkv42-nix-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1640  100  1640    0     0  11970      0 --:--:-- --:--:-- --:--:-- 11970

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3204.d16ffa15090 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.8`
 - channels(ben): `""`
 - channels(root): `"nixos-17.09.3204.d16ffa15090"`
 - nixpkgs: `/home/ben/dev/nixpkgs`
```
nixpkgs is at `9049f8a418b1d29f8066baec681684677fce28c7`

See also https://github.com/tweag/rules_haskell/issues/203

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38471

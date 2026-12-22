From: "ominit" <ominit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qemu-vm: regInfo path is wrong when the system depends on content-addressed derivations
Date: Tue, 22 Dec 2026 19:20:52 +0000
Message-ID: <606077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606077
X-GitHub-Login: ominit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`nixos/lib/store-registration-info.nix` builds the registration path with `baseNameOf`:
```nix
regInfoPath = "/nix/.ro-store/${baseNameOf regInfo}/registration";
```
When the VM's system closure includes a content-addressed (floating CA) derivation, `closure-info` becomes a deferred derivation. Its `outPath` at eval time is a placeholder of the form `/<hash>`, so `baseNameOf` returns `<hash>` and the string becomes `/nix/.ro-store/<hash>/registration`. At build time Nix rewrites every occurrence of `/<hash>` to the real output path, including the one inside this string. The VM is booted with:
```
regInfo=/nix/.ro-store/nix/store/<hash>-closure-info/registration
```
That file doesn't exist, so `register-nix-paths.service` fails:
```
register-nix-paths-start: line 5: /nix/.ro-store/nix/store/5rvy1j761k1ga1n5f8p3mac0hm8yg9j0-closure-info/registration: No such file or directory
```
The VM's Nix database never registers the system closure. `nix-store --check-validity /run/current-system` fails, and `nix-store --gc` inside the VM deletes paths the running system uses, such as glibc and nix.

## Steps to reproduce

`test.nix`:
```nix
{
  nixpkgs,
  contentAddressed ? true,
}: let
  pkgs = import nixpkgs {};
  dep = pkgs.runCommand "dep" (pkgs.lib.optionalAttrs contentAddressed {
    __contentAddressed = true;
    outputHashMode = "recursive";
    outputHashAlgo = "sha256";
  }) "echo hi > $out";
in
  pkgs.testers.runNixOSTest {
    name = "reginfo-ca";
    nodes.machine = {
      nix.enable = true;
      environment.etc.dep.source = dep;
    };
    testScript = ''
      machine.wait_for_unit("multi-user.target")
      machine.succeed("nix-store --check-validity /run/current-system")
    '';
  }
```
With `ca-derivations` enabled:
```
nix-build test.nix --arg nixpkgs <nixpkgs> --arg contentAddressed true   # fails
nix-build test.nix --arg nixpkgs <nixpkgs> --arg contentAddressed false  # passes
```
## Expected behaviour

The VM registers its closure whether or not the system depends on CA derivations.

## Possible fix

Either pass `"${regInfo}/registration"` without stripping the store directory, or compute the basename at runtime in the VM start script. I haven't checked whether `useNixStoreImage` relies on the `/nix/.ro-store` form.

The code predates #557239, which moved it out of `qemu-vm.nix` into `nixos/lib/store-registration-info.nix`.

## Metadata

- nixpkgs: 39b5f66b5e5b20ccd09f8bb68dfb44126068fe94 (also unchanged on master)
- Nix: 2.35.6, with `ca-derivations` enabled
- system: x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606077

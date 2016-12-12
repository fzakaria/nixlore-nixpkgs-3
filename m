From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add 'extraQemuOpts' to makeTest
Date: Mon, 12 Dec 2016 14:08:58 +0000
Message-ID: <21098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21098
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

I'm trying to test a piece of software that uses KVM with NixOS' vm test tools. Luckily, KVM supports nested virtualisation [1]. This PR enables me to pass the extra options to QEMU that enable nested VM's.

###### How to test nested KVM support in `makeTest`
1. Ensure that your kernel is configured to supported nested KVM: `boot.extraKernelParams = [ "kvm-intel.nested=1" ];` in `/etc/nixos/configuration.nix`
2. Run the following expression with this git revision of nixpkgs in the `NIX_PATH`
```
{ system ? builtins.currentSystem }:

with import (<nixpkgs> + "/nixos/lib/testing.nix") { inherit system; };
with import (<nixpkgs> + "/nixos/lib/qemu-flags.nix");
with pkgs.lib;

{
  nested_kvm_ok = makeTest {
    name = "nested-kvm-ok";

    extraQemuOpts = "-cpu qemu64,+vmx";

    machine = { config, pkgs, lib, nodes, ... }:
    {
      boot.kernelModules = [ "kvm-intel" ];
      virtualisation.memorySize = 768;
      virtualisation.diskSize = 2048;
    };

    testScript = ''
      startAll;
      $machine->succeed("grep vmx /proc/cpuinfo")
    '';
  };

  nested_kvm_fail = makeTest {
    name = "nested-kvm-fail";

    # Not enabled!
    #extraQemuOpts = "-cpu qemu64,+vmx";

    machine = { config, pkgs, lib, nodes, ... }:
    {
      boot.kernelModules = [ "kvm-intel" ];
      virtualisation.memorySize = 768;
      virtualisation.diskSize = 2048;
    };

    testScript = ''
      startAll;
      $machine->fail("grep vmx /proc/cpuinfo")
    '';
  };
}
```
[1] https://www.kernel.org/doc/Documentation/virtual/kvm/nested-vmx.txt

##### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21098
base-commit: a1892edcee7da13fb4dda1a2e6fc22b9d904671b

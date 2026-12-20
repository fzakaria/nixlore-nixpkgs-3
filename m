From: "pranav-sivaraman" <pranav-sivaraman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: index error with empty machine-id
Date: Sun, 20 Dec 2026 19:54:17 +0000
Message-ID: <605181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605181
X-GitHub-Login: pranav-sivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

WIth `system.etc.overlay.enable = true` and `system.etc.overlay.mutable = false` it makes an empty machine-id file
https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/system/etc/etc-activation.nix#L180-L212

In `systemd-boot-builder.py` checks that `/etc/machine-id` exists and assumes that it's not empty.

https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L478-L485

### Steps to reproduce

## Reproducer
```repo.nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6.tar.gz";
  pkgs = import nixpkgs { };
in
pkgs.testers.runNixOSTest {
  name = "systemd-boot-immutable-etc-install";

  nodes.machine =
    { modulesPath, pkgs, ... }:
    {
      imports = [ (modulesPath + "/profiles/minimal.nix") ];

      system.etc.overlay.enable = true;
      system.etc.overlay.mutable = false;
      systemd.sysusers.enable = true;
      users.mutableUsers = false;

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = false;

      environment.systemPackages = [ pkgs.dosfstools ];
      nix.enable = true;
      system.switch.enable = true;
      virtualisation.diskSize = 4096;
      virtualisation.memorySize = 2048;
    };

  testScript =
    { nodes, ... }:
    ''
      machine.start()
      machine.wait_for_unit("default.target")

      machine.succeed("mkdir -p /tmp/target/boot /tmp/target/run /tmp/target/tmp")
      machine.succeed("truncate -s 64M /tmp/esp.img")
      machine.succeed("mkfs.fat -F 32 /tmp/esp.img")
      machine.succeed("mount -o loop /tmp/esp.img /tmp/target/boot")

      machine.succeed(
          "nixos-install --root /tmp/target "
          "--system ${nodes.machine.system.build.toplevel} "
          "--no-channel-copy --no-root-passwd"
      )
    '';
}
```
## Reproducer command
```shell
nix build -L --no-link -f ./repro.nix
```
## Error Output
```shell

```
### Expected behaviour

`nixos-install` should succeed

### Screenshots

_No response_

### Relevant log output
```console
machine # [   39.594587] erofs (device erofs): mounted with root inode @ nid 36.
machine # Not checking switch inhibitors (action = boot)
machine # Traceback (most recent call last):
machine #   File "/nix/store/mzsh4jcg0mfzd1zc01dfm0x2bfcw90fq-systemd-boot/bin/systemd-boot", line 690, in <module>
machine #     main()
machine #     ~~~~^^
machine #   File "/nix/store/mzsh4jcg0mfzd1zc01dfm0x2bfcw90fq-systemd-boot/bin/systemd-boot", line 668, in main
machine #     install_bootloader(args)
machine #     ~~~~~~~~~~~~~~~~~~^^^^^^
machine #   File "/nix/store/mzsh4jcg0mfzd1zc01dfm0x2bfcw90fq-systemd-boot/bin/systemd-boot", line 481, in install_bootloader
machine #     machine_id = machine_file.readlines()[0].strip()
machine #                  ~~~~~~~~~~~~~~~~~~~~~~~~^^^
machine # IndexError: list index out of range
machine # Failed to install bootloader
[40.19s] machine: output: installing the boot loader...

[40.20s] !!! Traceback (most recent call last):
[40.21s] !!!   File "<string>", line 9, in <module>
[40.21s] !!!     machine.succeed(
[40.21s] !!!
[40.21s] !!! RequestedAssertionFailed: command `nixos-install --root /tmp/target --system /nix/store/841fvfjvaadq43kl4amz0rgg6jgs>
[40.21s] cleanup
[40.21s] kill QemuMachine (pid 8105)
machine # qemu-system-aarch64: terminating on signal 15 from pid 8105 (<unknown process>)
[40.23s] (finished: cleanup, in 0.03 seconds)
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.24.2) 2.35.3`
 - nixpkgs: `/nix/store/5nkhmqz763hkvibmrjbwfapcvva1zmcx-source`

### Notify maintainers

@JulienMalka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605181

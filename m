From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 01:23:16 +0000
Message-ID: <607101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225012316.gy6V1-hbWTX1pCLeGHy33DmNlWp1ozCIH0scmb6AwI0@z>

## Motivation

Although systemd supports PKCS#11-based LUKS unlocking, the NixOS systemd initrd lacks the components required to use this functionality with OpenSC-compatible smart cards.

This is particularly relevant following the removal of the scripted initrd and its `boot.initrd.luks.gpgSupport` option, as PKCS#11 provides an alternative hardware-backed LUKS unlocking mechanism.

## Implementation

This PR is organized into two distinct commits, separating the generic PC/SC infrastructure from its PKCS#11 consumer.

### PC/SC support

Introduce `boot.initrd.systemd.pcscd`, providing:

- Socket-activated PC/SC daemon.
- Configurable reader driver packages, defaulting to CCID.
- Integration of the corresponding udev rules.
- PC/SC group management.
- The `smartcard.target` referenced by systemd's smart card reader udev rules.
- Required libraries and dynamically loaded runtime dependencies.

The implementation follows the existing stage-2 `services.pcscd` module where applicable, while accounting for the constraints of the initrd environment.

In particular:

- The non-polkit variant of pcsclite avoids requiring polkit and D-Bus during early boot.
- The complete PC/SC library output is included because consumers such as OpenSC may dynamically load libraries through unversioned symlinks.
- `libgcc_s.so.1` is explicitly included and made discoverable by pcscd, as glibc requires it for thread unwinding.
- An explicit reader configuration file prevents pcscd from attempting to parse the entire `/etc` directory (see #121088).

The module is deliberately independent of cryptsetup and PKCS#11, allowing other early-boot consumers, such as FIDO2-over-PC/SC, to reuse the same infrastructure.

### PKCS#11 support

Introduce `boot.initrd.systemd.pkcs11`, providing:

- Systemd PKCS#11 cryptsetup token plugin.
- OpenSC PKCS#11 provider.
- Required p11-kit library and module registration.
- Automatic activation of the initrd PC/SC infrastructure.
- Instance-specific cryptsetup service dependencies.
- Optional PKCS#11 diagnostic utilities and verbose logging.

Only cryptsetup services associated with devices configured with a `pkcs11-uri=` crypttab option receive the additional PC/SC dependencies.

These dependencies deliberately use `Wants=` and `After=` rather than `Requires=`.

During development, using `Requires=` was observed to cause premature detachment of encrypted mappings when the PC/SC socket was stopped during initrd cleanup. Using a weak dependency avoids coupling the lifetime of encrypted mappings to that of the PC/SC socket and also permits password-based unlocking if the PC/SC infrastructure fails to start.

Both modules are registered in the standard NixOS module list and remain disabled by default.

## Usage

To enable PKCS#11-based LUKS unlocking:

```nix
boot.initrd.systemd.pkcs11.enable = true;

boot.initrd.luks.devices.example = {
  device = "/dev/disk/by-uuid/...";
  crypttabExtraOpts = [
    "pkcs11-uri=auto"
    "token-timeout=10s"
  ];
};
```

The LUKS device must first be enrolled with a compatible PKCS#11 token using `systemd-cryptenroll`.

PC/SC support is automatically enabled when PKCS#11 support is enabled.

For troubleshooting, PKCS#11 diagnostics can be enabled independently:

```nix
boot.initrd.systemd.pkcs11.debug = true;
```

Generic PC/SC support can also be enabled independently:

```nix
boot.initrd.systemd.pcscd.enable = true;
```

## Validation

The implementation was developed and tested on physical x86_64-linux hardware running NixOS 26.11, using two YubiKeys with distinct RSA-2048 PIV keys configured to require both PIN authentication and physical touch.

The tested configuration uses a dedicated encrypted key device containing a shared keyfile used to unlock three additional LUKS devices, including swap.

The following scenarios were successfully tested during development:

- Unlocking with either YubiKey individually.
- Unlocking with both YubiKeys connected.
- Password-based fallback without a connected YubiKey.
- Suspend-to-RAM and resume.
- Hibernation and resume.
- Full shutdown and subsequent boot.
- Booting with PKCS#11 diagnostics enabled and disabled.
- Preservation of encrypted mappings across the initrd-to-stage-2 transition.
- Successful swap activation.
- No failed systemd units.

The implementation was initially developed as a single module. Its subsequent extraction into two independent modules was verified to produce a byte-for-byte identical initrd, followed by a successful reboot.

Standalone PC/SC consumers and FIDO2-over-PC/SC have not been independently tested.

## Related work and discussions

- #265366
  Systemd cryptsetup token plugin support.
- #568766
  PC/SC support in the systemd initrd.
- #487497
  Cryptsetup and systemd token plugin packaging.
- LudovicRousseau/PCSC#266
  PC/SC integration in the NixOS initrd.
- systemd/systemd#45574
  Single-authentication unlocking of multiple LUKS devices using hardware tokens.
- [ElvishJerricco's PKCS#11 migration approach](https://discourse.nixos.org/t/where-to-go-from-boot-initrd-luks-gpgsupport/77294/6)
  Using a dedicated encrypted key device to unlock multiple LUKS devices with a single hardware token authentication.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Disclaimer: we were also assisted by an LLM to draft this PR's text.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Physical hardware validation of PKCS#11-based LUKS unlocking on NixOS 26.11.
  - [x] Byte-for-byte initrd equivalence following module extraction.
  - [x] Successful reboot following module extraction.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607101
base-commit: 9e4891880d2370e659509e32c8e5c2295bc96e22

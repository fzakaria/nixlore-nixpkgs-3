From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd-boot: write EFI boot entries with the real partition
Date: Mon, 28 Dec 2026 12:54:18 +0000
Message-ID: <608466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608466
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #598294

Updating systemd-boot left both of my Jetsons with EFI boot entries containing an all-zero partition ID. NixOS passed the partition path through `SYSTEMD_ESP_PATH`, which bypasses the lookup `bootctl` needs to write the correct ID. This change passes the path through `espPath`, and uses `xbootldrPath` for a separate boot partition. The new VM test fails before the fix and passes after it; I have not boot-tested the change on the Jetsons

https://github.com/systemd/systemd/blob/main/docs/ENVIRONMENT.md

> `$SYSTEMD_ESP_PATH=…` — override the path to the EFI System Partition. This may be used to override ESP path auto detection, and redirect any accesses to the ESP to the specified directory. Note that unlike with `bootctl`'s `--path=` switch only very superficial validation of the specified path is done when this environment variable is used.

`nixosTests.systemd-boot.update`, before:

```
subtest: Test that the EFI boot entries point at the ESP
!!! Test "Test that the EFI boot entries point at the ESP" failed with error: "Expected all entries on 1c06f03b-704e-4657-b9cd-681a087a2fdc:
```

After:

```
subtest: Test that the EFI boot entries point at the ESP
(finished: subtest: Test that the EFI boot entries point at the ESP, in 0.08 seconds)
```

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608466
base-commit: 441968f6ca1b72a1260b87512bbef45321fa2aba

From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/networking: remove sleeps after stopping scripted virtual interfaces
Date: Sat, 12 Dec 2026 23:11:47 +0000
Message-ID: <601584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601584
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212231147.53he0jKNINtuhQJgIPsK9c_oxnEGAbKg7sJLlux4TRY@z>

Remove five `machine.sleep(10)` calls after blocking `systemctl stop` calls in `nixosTests.networking.scripted.virtual`. This cuts ~50s per run from a `nixos-unstable` `tested` VM test without changing any assertions.

Each stop hook runs synchronously before `systemctl stop` returns:

| Unit | Hook | Existing check |
| --- | --- | --- |
| `network-addresses-tap0` | `ExecStop` deletes addresses on `tap0` | `192.168.1.1` is absent |
| `network-addresses-tun0` | `ExecStop` deletes addresses on `tun0` | `192.168.1.2` is absent |
| `tap0-netdev` | `ExecStopPost` runs `ip link del dev tap0` | Final TUN/TAP list is empty |
| `tun0-netdev` | `ExecStopPost` runs `ip link del dev tun0` | Final TUN/TAP list is empty |
| `tun1-netdev` | `ExecStopPost` runs `ip link del dev tun1` | Final TUN/TAP list is empty |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

Verified on `x86_64-linux` with forced rebuilds at base `99a61e6c29b3` and at this commit:

```sh
nix build .#nixosTests.networking.scripted.virtual --no-link
timeout 95 nix build .#nixosTests.networking.scripted.virtual --offline --no-link --rebuild -L
```

| Measurement | Before | After |
| --- | ---: | ---: |
| Test interfaces' addresses clean up | 20.21s | 0.17s |
| Test interfaces clean up | 30.29s | 0.17s |
| Test script total | 59.45s | 9.13s |

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

Assisted-by: OpenAI Codex (GPT-6.3-Astra) and OpenCode (Muse Ember 1.1 Free) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601584
base-commit: ff134d17e37602aef48b92bfdbe408b6ee481a8c

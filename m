From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/testing: add Rewind VM as a test driver
Date: Wed, 23 Dec 2026 11:09:04 +0000
Message-ID: <606353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223110904.XLMBOwhWfV1ZXwS-3PVjNVJcoM7BhCwrNL-yBG866cE@z>

Add [Rewind VM](https://rewindvm.dev/) as a test driver, offering testing using a deterministic run-time.
This makes test results themselves reproducible, i.e. factoring out indeterminism from the CPU (limited to 1 core).

This helps [catch](https://fzakaria.com/2026/10/03/rewind-vm-a-flaky-build-you-only-catch-once) flaky builds, [debug](https://fzakaria.com/2026/11/05/rewinding-by-fast-forwarding) them, get the [profiling data](https://fzakaria.com/2026/11/12/worshipping-at-the-altar-of-brendan-gregg) to optimize performance, and incidentally can save on test run-time by [skipping waits](https://fzakaria.com/2026/12/11/qemu-is-wasting-your-time).

[Usage example](https://github.com/KiaraGrouwstra/nixpkgs/blob/rewindvm-test-foundation/nixos/tests/nixos-test-driver/rewind-miniflux.nix):

```nix
{
  name = "rewind-miniflux";
  meta.hydraPlatforms = [ ];

  rewindvms.server = {
    services.miniflux.enable = true;
    # ...
  };
  containers.client = { };

  testScript = ''
    # ...
  '';
}
```

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606353
base-commit: 312c8f75ae877a556ab5106edf0dbfe87f694515

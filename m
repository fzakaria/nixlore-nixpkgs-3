From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Mon, 27 Jul 2026 20:21:41 +0000
Message-ID: <546421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260727202141.VRQROSbLOIdv0zo8XUvXgYSpSmBiSFbI_snSDy5DGcI@z>

Creating this PR as a result of #545966.

While that turned out to be a case of local store corruption it seems like a good idea to guard against invalid configuration since dbus does not handle it gracefully.

This adds a build-time check to ensure all the `*.conf` files included through `makeDBusConf` are actually valid XML. While dbus-broker appears to define a DTD it is explicitly not meant for validation.

Validated that this will reject the following configuration:
```nix
  services.dbus.packages = [(
    pkgs.runCommand "broken-config" {} ''
      mkdir -p $out/share/dbus-1/system.d

      touch $out/share/dbus-1/system.d/other.conf
    ''
  )];
```
Result:
```console
check-dbus-config-broken-config> /nix/store/a9rivcggvdgg2wq2mfgskxf5l5c8vsw1-broken-config/share/dbus-1/system.d/other.conf:1: parser error : Document is empty
check-dbus-config-broken-config> ^
check-dbus-config-broken-config> d-bus check failed due to invalid XML
error: builder for '/nix/store/fawqz5y9g7vz3mk740j4wv9p44xr3k3r-check-dbus-config-broken-config.drv' failed with exit code 1;
       last 4 log lines:
       > /nix/store/a9rivcggvdgg2wq2mfgskxf5l5c8vsw1-broken-config/share/dbus-1/system.d/other.conf:1: parser error : Document is empty
       >
       > ^
       > d-bus check failed due to invalid XML
       For full logs, run:
           nix log /nix/store/fawqz5y9g7vz3mk740j4wv9p44xr3k3r-check-dbus-config-broken-config.drv
error: 1 dependencies of derivation '/nix/store/mrb618d5g7qv2qhqalv3b4gl45kh8y07-nixos-system-cetoddle-26.05.20260724.597283a.drv' failed to build
```
Also ran the `nixosTests.power-profiles-daemon` test since it appears to go through dbus.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546421
base-commit: edab817dd192039e555fcff47fb34ed2cfece6d6

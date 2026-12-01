From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] wine: enable build on aarch64-darwin
Date: Tue, 01 Dec 2026 15:42:15 +0000
Message-ID: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201154215.pxIJFNHEFlnWudOwx27RusrN_4tM4KYHGLlaHm0cO10@z>

This PR builds Wine for aarch64-darwin. This support has limitations. You must have a paid developer account or disable AMFI.

I have a paid developer account, so I followed the [instructions on the Wine wiki](https://gitlab.winehq.org/wine/wine/-/wikis/MacOS-Building/ARM64-Provisioning-Profiles) to obtain a provisioning profile. I then performed the following steps:

1. Copied the provisioning profile to `<wine>/lib/wine/aarch64-unix/wine.app/Contents/embedded.provisionprofile`; then
2. Re-signed the `wine.app` bundle:
    ```shell
    $ codesign -s $developer_id -f --entitlements $plist_path/wine_arm64_entitlements.plist $wine_path/<wine>/lib/wine/aarch64-unix/wine.app
    ```
I was able to download and install the ARM64 Vulkan SDK. See below for its ARM64 Windows build of Vulkan Caps Viewer running on aarch64-darwin with KosmicKrisp.

https://github.com/user-attachments/assets/0aa69216-ed13-41f8-8769-2da0145f5fbc

Closes https://github.com/NixOS/nixpkgs/issues/524221

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596152
base-commit: 007d207c83ec4c57c10a3770a3b65d863fdaede3

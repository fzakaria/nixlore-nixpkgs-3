From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webex: remove libgcrypt usage
Date: Sat, 19 Dec 2026 15:25:18 +0000
Message-ID: <604704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604704
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgcrypt is only used by the bundeled libtp.so:
```
❯ lddtree ./opt/Webex/lib/libtp.so
./opt/Webex/lib/libtp.so (interpreter => None)
    libutil.so => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libutil.so
        ld-linux-x86-64.so.2 => None
    libmediastores.so => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libmediastores.so
    libpthread.so.0 => None
    libdl.so.2 => None
    libgio-2.0.so.0 => None
    libgobject-2.0.so.0 => None
    libglib-2.0.so.0 => None
    libheimntlm.so.0 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libheimntlm.so.0
        libkrb5.so.26 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libkrb5.so.26
            libhx509.so.5 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libhx509.so.5
            libasn1.so.8 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libasn1.so.8
            libheimbase.so.1 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libheimbase.so.1
            libcrypt.so.1 => None
        libwind.so.0 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libwind.so.0
        libhcrypto.so.4 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libhcrypto.so.4
        libcom_err.so.1 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libcom_err.so.1
        libroken.so.18 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libroken.so.18
            libresolv.so.2 => None
    libgcrypt.so.20 => None
    libstdc++.so.6 => /home/user/Documents/nix/Webex_ubuntu/opt/Webex/lib/libstdc++.so.6
    libm.so.6 => None
    libgcc_s.so.1 => None
    libc.so.6 => None
```
but there are no mentions of gcrypt in the symbols or via strings

So I decided to remove the library via patchelf

Not 100% confident this works, but the application start successfully to the login page

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604704
base-commit: d11f4806663cd4e96f0e7cc876761a74ef7fde0c

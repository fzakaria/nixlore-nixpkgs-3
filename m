From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia: devendor network stack dependencies for 1.12+
Date: Fri, 23 Oct 2026 11:07:16 +0000
Message-ID: <577762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577762
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023110716.O4mFjhXhpu2z4ie_cxUMAW9F47a36kD8oQ6iKYel0Pg@z>

Follow up from https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6222911158, it devendors OpenSSL and other networking dependencies (git, ssh etc) with nixpkgs versions. Affected 1.12 and 1.13 versions successfully built on `x86_64-linux` with basic functionality checked. Requires proper testing, especially on Darwin.

Julia >= 1.12 swapped its vendored TLS stack from mbedtls to OpenSSL, enabling devendoring of OpenSSL, curl, libgit2, libssh2, nghttp2, and zlib (and zstd for >= 1.13) via upstream USE_SYSTEM_* make flags.

Key changes:
- Enable `USE_SYSTEM_{OPENSSL,LIBSSH2,NGHTTP2,CURL,LIBGIT2,ZLIB}=1` on 1.12+ and `USE_SYSTEM_ZSTD=1` on 1.13+.
- In `postInstall`, skip removing vendored `cert.pem` on 1.12+ where `USE_SYSTEM_LIBGIT2=1` skips staging it.
- Set `LIBWHICH_LIBRARY_PATH` and `LD_LIBRARY_PATH` to `networkStackLibs` for base/Makefile libwhich bare dlopen lookups.
- Add networkStackLibs to `RUNPATH` in `postFixup` for `libjulia-internal`, `libjulia-codegen`, and `libexec/julia/lld` to resolve versioned sonames dlopened by stdlib JLLs and needed by lld during pkgimage precompilation.
- Skip upstream stdlib JLL stub tests asserting exact BinaryBuilder pinned version numbers, verified instead via postInstallCheck smoke tests.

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
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577762
base-commit: c30abbac97413ab0a98a3ec0a11fc03e814fce3b

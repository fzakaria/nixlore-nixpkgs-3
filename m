From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nethack: Fix cross compiling and various updates
Date: Tue, 29 Dec 2026 05:06:51 +0000
Message-ID: <608810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608810
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229050651.QwV_XU3dV78sAzJsfhvIUrySABBatcKZBWmqNt1pU30@z>

We get nethack to start building with libuuid which I understand is useful for save games and bones files. This is a bit tricky since the build system attempts to detect libuuid and the method that it uses to do so won't work with nix. So, what we do is we add libuuid to buildInputs and then hack the build scripts so that they no longer attempt to find libuuid. Previously, the fallback in that case would be to skip libuuid - but we hack it to instead default to using it. If this were to break in the future, builds would fail as opposed to defaulting to skipping it again.

We change how the makedefs, dlb, and tilemap programs are installed. Previously, we'd always install them when not cross-compiling into $out/libexec/nethack/. These programs are useful when cross compiling but I don't think are needed when just playing the game - so always including them bloats the closure size. Instead, we only install them if the "includeTools" option is set. We then set this when we need to build a native version when cross compiling but leave it unset otherwise. The result should be that we have a smaller closure size for the native install. The downside is that we may have to build nethack an extra time when cross compiling - since the version of nethack that includes the tools won't be in the nixpkgs cache. I think this is a reasonable tradeoff to reduce the closure size for most users.

We also update our patches to the build scripts to find "ranlib" when cross compiling.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608810
base-commit: c2698eb1935d3a8a4fa753ff23287dd7b7cafdd9

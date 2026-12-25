From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fluffychat: 2.11.5 -> 2.12.0
Date: Fri, 25 Dec 2026 23:00:47 +0000
Message-ID: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230047.vmp0ZB8Fkqy0QsWPw5kQdQvCgIqBn27PPbPkuou5LN0@z>

The motive for this change is to fix the font issue on aarch64-linux as reported by https://github.com/NixOS/nixpkgs/issues/573374. To fix the font issue flutter 3.50 was required and I initially only wanted to upgrade the flutter version, and keep the current fluffychat version.

After looking at the upstream git repo, only fluffychat version 2.12.0 supports building with flutter 3.50.

I had to add version of some dependencies along the way, and fix a URL because repository moved, which caused a HTTP 404 on a script.

~~currently does not build because it's trying to access github.com (which is blocked by the sandbox, have not taken a look yet and I need to go sleep now). I have attached the output of the build log (`nix-store -l /nix/store/1bf7kk7a512vqgjh90f0srb9mcahza0i-fluffychat-linux-2.12.0.drv`) [fluffychat-build.log](https://github.com/user-attachments/files/36852405/fluffychat-build.log)~~ the LLM helped me to get started and put a inline derivation in `fluffychat/package.nix`, and I took over and created a proper `livekit_ffi` package, I looked at other packages inside `pkgs/development/compilers/dart/package-source-builders` to create something similar. Feel free to correct me on this.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607431
base-commit: 69d07fb66a3c847cfe75f249c13edec0554f7bc2

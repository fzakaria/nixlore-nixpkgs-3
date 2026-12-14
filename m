From: "stubbedev" <stubbedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xilo: init at 2.0.10
Date: Mon, 14 Dec 2026 20:20:19 +0000
Message-ID: <602465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602465
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214202019.Hf9BATCG6P0fRQd_IfZl8RK5KMkmaC3EK5SaezPjIyM@z>

Homepage: https://github.com/stubbedev/xilo

From the upstream README:

> A self-hosted [Nix binary cache](https://nix.dev/manual/nix/latest/store/types/http-binary-cache-store) in a single Go binary. One static executable is the server, the admin dashboard and the push client. It needs no other services.

> - **One binary, no dependencies.** SQLite or PostgreSQL for metadata, local disk or any S3-compatible bucket for data.
> - **Deduplicated storage.** Content-defined chunking (FastCDC) shares bytes across every path and every cache, and compresses them with zstd at rest.
> - **Fast pushes.** The client uploads only the chunks the server is missing, and can skip paths an upstream cache such as `cache.nixos.org` already signed.

Requested in stubbedev/xilo#72.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

AI disclosure: the commits were prepared with Claude Code (claude-opus-5-5), as their `Assisted-by:` trailers state, and so was this description, which consists of the template and quotes from the upstream README. Opened as a draft for the author's review.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602465
base-commit: dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0

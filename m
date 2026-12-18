From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pq-doctor: init at 0.52.0
Date: Fri, 18 Dec 2026 16:20:33 +0000
Message-ID: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162033.4KN--WX_7heJV4g6G83nKAzfk13ZdNDLSudPB17EFYs@z>

## Description

Adds `pq-doctor` 0.24.0, an open-source post-quantum readiness audit CLI:

- Audits TLS, SSH, outbound runtimes, databases, tunnels, containers, Kubernetes services and cloud accounts for negotiated hybrid ML-KEM key exchange, signature algorithms and certificate keys.
- Emits CycloneDX 1.6 CBOMs (`--cbom`), validated against the official CycloneDX 1.6 schema in upstream CI.
- Prints a per-layer verdict and a fix plan (`heal`); changes nothing itself.
- Builds from source with `rustPlatform.buildRustPackage`, uses nixpkgs' `aws-lc`, and installs the binary, bash/fish/zsh completions and the man page.

Upstream: https://github.com/fakiolinho/pq-doctor · https://fakiolinho.github.io/pq-doctor/

## Changes

- `pkgs/by-name/pq/pq-doctor/package.nix`
- `maintainers/maintainer-list.nix`: adds `fakiolinho` (GitHub ID 2962687)

## Testing

- Upstream CI runs the full test suite on Linux, macOS and Windows for v0.24.0.
- `nix-build -A pq-doctor` was run in an `aarch64-linux` `nixos/nix` container; the build phase succeeded and the test suite ran. `inetutils` is added to `nativeCheckInputs` because `tests/merge.rs` calls the `hostname` command, which is not in the minimal Nix build PATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604279
base-commit: d510c96839bc8b6c71501af03eb117003a057cc2

From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pq-doctor: init at 0.56.0
Date: Fri, 18 Dec 2026 16:20:33 +0000
Message-ID: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218162033.T24q2laPqbbAxsCQNkB6_bKqY6qzwCIqAYn6XyE9kfI@z>

## Description

Adds `pq-doctor` 0.56.0, an open-source post-quantum readiness audit CLI:

- Audits TLS, SSH, outbound runtimes, databases, tunnels, containers, Kubernetes services and cloud accounts for negotiated hybrid ML-KEM key exchange, signature algorithms and certificate keys.
- Emits CycloneDX 1.6 CBOMs (`--cbom`), validated against the official CycloneDX 1.6 schema in upstream CI.
- Prints a per-layer verdict and a fix plan (`heal`); changes nothing itself.
- Builds from source with `rustPlatform.buildRustPackage`, uses nixpkgs `aws-lc`, and installs the binary, bash/fish/zsh completions and the man page.

Upstream: https://github.com/fakiolinho/pq-doctor · https://fakiolinho.github.io/pq-doctor/

## Changes

- `pkgs/by-name/pq/pq-doctor/package.nix`
- `maintainers/maintainer-list.nix`: adds `fakiolinho` (GitHub ID 2962687)

## Testing

- Upstream release CI for v0.56.0 passed the full test suite on Linux, macOS and Windows.
- `nix build` of the updated package in a `nixos/nix` container passed, including the check phase and `versionCheckHook`.
- Source and `cargoHash` were refreshed for v0.56.0 (the Cargo dependency graph is unchanged; only the package version and source hash changed).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604279
base-commit: d510c96839bc8b6c71501af03eb117003a057cc2

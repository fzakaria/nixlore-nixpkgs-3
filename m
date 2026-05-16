From: "rachyandco" <rachyandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nym-vpnd, nym-vpnc, nym-vpn-app: init at 2026.18.1; nixos/nym-vpn: init module
Date: Sat, 16 May 2026 14:16:22 +0000
Message-ID: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516141622.Bv23jJO1_qcHPxCOzOmYgImkIkKzwPZ2sc0SQsGs3S4@z>

[NymVPN](https://nymvpn.com) is a VPN client for the Nym mixnet. This adds its daemon, command line client and desktop app, and a NixOS module to run the daemon.

This PR used to add `nym-vpn-app` 1.29.4 alone. It now addresses the review comments:

- `cargoHash` instead of a vendored `Cargo.lock`
- the daemon is packaged, so the app is usable

Supersedes #519916 (the wireguard-go library is now `nym-vpnd.libwg`) and #568366.

## Things done

- Built on x86_64-linux: `nym-vpnd`, `nym-vpnc`, `nym-vpn-app`
- `nixosTests.nym-vpn` passes: the daemon starts, polkit knows its action, a member of the `nym-vpn` group can query the daemon, another user is refused, `nym-exclude` is a setuid wrapper
- `passthru.updateScript` of `nym-vpnd` also updates the hashes of `nym-vpn-app`, which shares its source
- Added a release notes entry for the new module

I work at Nym Technologies. An LLM-based coding assistant (Claude Code) was used to write the packages, module and test; I reviewed and tested the result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520938
base-commit: 73b8f559995d5612a113631cb6a305501adac263

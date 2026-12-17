From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim 0.10.0 before 0.13.0 Stack-based Buffer Overflow via grid_line Cell in TUI
Date: Thu, 17 Dec 2026 12:36:34 +0000
Message-ID: <603716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603716
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4041)

## [CVE-2026-152809](https://tracker.security.nixos.org/suggestions/by-id/94209) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152809))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Neovim 0.10.0 before 0.13.0 Stack-based Buffer Overflow via grid_line Cell in TUI**
Neovim 0.10.0 before 0.13.0 contains a stack-based buffer overflow in the TUI client that allows a malicious server to overwrite the client stack by sending oversized grid_line cell text. Attackers controlling a server attached via --remote-ui, :connect or remote ssh can send one redraw notification so print_cell_at_pos() overflows a 32-byte buffer, overwriting the saved return address and crashing the client.

### References

- [Nvim v0.13.0 Release Notes](https://github.com/neovim/neovim/releases/tag/v0.13.0) (`release-notes`)
- https://github.com/neovim/neovim/blob/v0.12.7/src/nvim/grid.c#L83-L86 (`technical-description`)
- [GitHub Security Advisory (GHSA-gx93-x2vq-27vj)](https://github.com/neovim/neovim/security/advisories/GHSA-gx93-x2vq-27vj) (`vendor-advisory`)
- https://github.com/neovim/neovim/blob/v0.12.7/src/nvim/tui/tui.c#L1127-L1139 (`technical-description`)
- https://github.com/neovim/neovim/commit/b7fc402744dbd72caac42a146fad15a9367b6ab5 (`patch`)
- https://github.com/neovim/neovim/blob/v0.12.7/src/nvim/msgpack_rpc/unpacker.c#L472-L496 (`technical-description`)
- [VulnCheck Advisory: Neovim 0.10.0 before 0.13.0 Stack-based Buffer Overflow via grid_line Cell in TUI](https://www.vulncheck.com/advisories/neovim-0.10.0-before-0.13.0-stack-based-buffer-overflow-via-grid-line-cell-in-tui) (`third-party-advisory`)

## Affected packages

- `neovim-unwrapped` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+neovim-unwrapped+in%3Atitle))
  - 0.13.0@master
  - 0.12.4@release-26.05
  - 0.12.7@release-26.11

## Affected package maintainers

@PerchunPak, @khaneliman, @mrcjkb, @GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603716

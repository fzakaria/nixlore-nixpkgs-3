From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Game Music Emu (libgme) before 0.6.6 Out-of-Bounds Write via Uninitialized Ay_Emu::apu_addr
Date: Thu, 17 Dec 2026 12:33:17 +0000
Message-ID: <603681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603681
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4007)

## [CVE-2026-151648](https://tracker.security.nixos.org/suggestions/by-id/93268) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151648))

**7.3 HIGH** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Game Music Emu (libgme) before 0.6.6 Out-of-Bounds Write via Uninitialized Ay_Emu::apu_addr**
Game Music Emu (libgme) before 0.6.6 contains an out-of-bounds write vulnerability because Ay_Emu::apu_addr is never initialized before AY data port writes. Attackers can supply a crafted AY file that writes the data port first, making Ay_Apu::write_data_() corrupt heap memory and crash applications.

### References

- [game-music-emu 0.6.6 Release Notes](https://github.com/libgme/game-music-emu/releases/tag/0.6.6) (`release-notes`)
- https://github.com/libgme/game-music-emu/blob/0.6.5/gme/Ay_Apu.cpp#L120-L143 (`technical-description`)
- https://github.com/libgme/game-music-emu/blob/0.6.5/gme/Ay_Emu.cpp#L282-L296 (`technical-description`)
- [GitHub Security Advisory (GHSA-grjp-3pwx-cjm6)](https://github.com/libgme/game-music-emu/security/advisories/GHSA-grjp-3pwx-cjm6) (`vendor-advisory`)
- https://github.com/libgme/game-music-emu/commit/76c49fac89aaefa232fb44b2ef7d924e56bf2f30 (`patch`)
- [VulnCheck Advisory: Game Music Emu (libgme) before 0.6.6 Out-of-Bounds Write via Uninitialized Ay_Emu::apu_addr](https://www.vulncheck.com/advisories/game-music-emu-libgme-before-0.6.6-out-of-bounds-write-via-uninitialized-ay-emu-apu-addr) (`third-party-advisory`)

## Affected packages

- `game-music-emu` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+game-music-emu+in%3Atitle))
  - 0.6.5@master
  - 0.6.4@release-26.05
  - 0.6.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603681

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Game Music Emu (libgme) before 0.6.6 Heap Buffer Overflow via VGM PSG Clock
Date: Thu, 17 Dec 2026 12:35:06 +0000
Message-ID: <603696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603696
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4022)

## [CVE-2026-151647](https://tracker.security.nixos.org/suggestions/by-id/93654) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151647))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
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

**Game Music Emu (libgme) before 0.6.6 Heap Buffer Overflow via VGM PSG Clock**
Game Music Emu (libgme) before 0.6.6 contains a heap-based buffer overflow vulnerability because Vgm_Emu::load_mem_() accepts VGM header PSG clock values without a lower bound. Attackers can supply a crafted VGM file with a tiny PSG clock, causing Blip_Buffer::remove_samples() to write past its heap buffer during playback, corrupting memory and crashing applications.

### References

- [game-music-emu 0.6.6 Release Notes](https://github.com/libgme/game-music-emu/releases/tag/0.6.6) (`release-notes`)
- https://github.com/libgme/game-music-emu/blob/0.6.5/gme/Vgm_Emu.cpp#L341-L345 (`technical-description`)
- [GitHub Security Advisory (GHSA-w4wg-r8rh-7frg)](https://github.com/libgme/game-music-emu/security/advisories/GHSA-w4wg-r8rh-7frg) (`vendor-advisory`)
- https://github.com/libgme/game-music-emu/blob/0.6.5/gme/Blip_Buffer.cpp#L176-L187 (`technical-description`)
- https://github.com/libgme/game-music-emu/commit/7d5168b902af54d65f6b3c6e786cf66dda40dc00 (`patch`)
- https://github.com/libgme/game-music-emu/commit/a09545417210df1341fb1cf26465bc381fcc1557 (`patch`)
- [VulnCheck Advisory: Game Music Emu (libgme) before 0.6.6 Heap Buffer Overflow via VGM PSG Clock](https://www.vulncheck.com/advisories/game-music-emu-libgme-before-0.6.6-heap-buffer-overflow-via-vgm-psg-clock) (`third-party-advisory`)

## Affected packages

- `game-music-emu` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+game-music-emu+in%3Atitle))
  - 0.6.5@master
  - 0.6.4@release-26.05
  - 0.6.5@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603696

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minizip-ng 4.2.2 Heap Buffer Overflow in mz_path_is_symlink_target_safe via Crafted Symlink Entry
Date: Thu, 17 Dec 2026 12:35:34 +0000
Message-ID: <603701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603701
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4027)

## [CVE-2026-71516](https://tracker.security.nixos.org/suggestions/by-id/93801) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-71516))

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

**minizip-ng 4.2.2 Heap Buffer Overflow in mz_path_is_symlink_target_safe via Crafted Symlink Entry**
minizip-ng 4.2.2 contains a heap-based buffer overflow in mz_path_is_symlink_target_safe() in mz_os.c that allows an attacker who supplies a crafted ZIP archive to write attacker-controlled data past the end of a heap allocation during extraction. The function copies the parent directory portion of the symbolic link output path into a fixed 1024-byte buffer with strncpy() without checking its length, and the output path is derived from the archive entry name, so an entry marked as a symbolic link whose name is a directory path longer than 1024 bytes overflows the buffer with both length and contents controlled by the attacker. Applications that extract untrusted archives with minizip-ng can crash, and further memory corruption may be possible depending on heap layout.

### References

- [Pull Request](https://github.com/zlib-ng/minizip-ng/pull/1040) (`issue-tracking`, `patch`)
- [Commit Introducing the Vulnerability](https://github.com/zlib-ng/minizip-ng/commit/131d59ba390d65112f3656f6b1a3f8b67e4d64fc) (`technical-description`)
- [Patch Commit](https://github.com/zlib-ng/minizip-ng/commit/86dd3e2b5628125dc6a7d17287187c0732d1bc70) (`issue-tracking`, `patch`)
- [VulnCheck Advisory: minizip-ng 4.2.2 Heap Buffer Overflow in mz_path_is_symlink_target_safe via Crafted Symlink Entry](https://www.vulncheck.com/advisories/minizip-ng-4.2.2-heap-buffer-overflow-in-mz-path-is-symlink-target-safe-via-crafted-symlink-entry) (`third-party-advisory`)

## Affected packages

- `minizip-ng` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minizip-ng+in%3Atitle))
  - 4.2.2@master
  - 4.1.0@release-26.05
  - 4.2.2@release-26.11
- `minizip-ng-compat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minizip-ng-compat+in%3Atitle))
  - 4.2.2@master
  - 4.2.2@release-26.11

## Affected package maintainers

@risicle, @kuflierl

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603701

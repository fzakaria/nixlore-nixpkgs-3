From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcddb through 1.3.2 Stack-based Buffer Overflow via cddb_write_data()
Date: Thu, 17 Dec 2026 12:32:07 +0000
Message-ID: <603677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603677
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4003)

## [CVE-2021-48029](https://tracker.security.nixos.org/suggestions/by-id/93153) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2021-48029))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**libcddb through 1.3.2 Stack-based Buffer Overflow via cddb_write_data()**
libcddb through 1.3.2 contains a stack-based buffer overflow in cddb_write_data() where the CDDB_WRITE_APPEND macro advances past a 4096-byte stack buffer without bounds checking. Attackers controlling a queried CDDB server or the local ~/.cddbslave cache can supply long track titles that overflow the buffer during cddb_write(), crashing the application or corrupting the stack frame.

### References

- https://libcddb.sourceforge.net/ (`product`)
- https://sourceforge.net/p/libcddb/patches/8/ (`patch`, `issue-tracking`)
- https://sources.debian.org/src/libcddb/1.3.2-7.1/lib/cddb_cmd.c/#L1352-L1414 (`technical-description`)
- https://sources.debian.org/src/libcddb/1.3.2-7.1/lib/cddb_cmd.c/#L1428-L1469 (`technical-description`)
- [VulnCheck Advisory: libcddb through 1.3.2 Stack-based Buffer Overflow via cddb_write_data()](https://www.vulncheck.com/advisories/libcddb-through-1.3.2-stack-based-buffer-overflow-via-cddb-write-data) (`third-party-advisory`)

## Affected packages

- `libcddb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libcddb+in%3Atitle))
  - 1.3.2@master
  - 1.3.2@release-26.05
  - 1.3.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603677

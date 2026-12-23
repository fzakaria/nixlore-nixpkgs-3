From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xastir through 2.2.6 NULL Pointer Dereference via UDP_Server in x_spider.c
Date: Wed, 23 Dec 2026 14:47:42 +0000
Message-ID: <606483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606483
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4132)

## [CVE-2026-156928](https://tracker.security.nixos.org/suggestions/by-id/98451) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156928))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**Xastir through 2.2.6 NULL Pointer Dereference via UDP_Server in x_spider.c**
Xastir through 2.2.6 contains a NULL pointer dereference vulnerability in UDP_Server() in src/x_spider.c that allows remote attackers to crash the UDP server by sending a newline-less datagram. Attackers reaching an enabled UDP Server Port on port 2023 can send a callsign and computed passcode without a newline, causing a read of address 1 and disabling the listener until restart.

### References

- https://github.com/Xastir/Xastir/blob/Release-2.2.6/src/x_spider.c#L1688-L1694 (`technical-description`)
- https://github.com/Xastir/Xastir/commit/5fa3edf3e20bade0eda4b46369084845fd897ecc (`patch`)
- [VulnCheck Advisory: Xastir through 2.2.6 NULL Pointer Dereference via UDP_Server in x_spider.c](https://www.vulncheck.com/advisories/xastir-through-2.2.6-null-pointer-dereference-via-udp-server-in-x-spider-c) (`third-party-advisory`)

## Affected packages

- `xastir` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xastir+in%3Atitle))
  - 2.2.4@master
  - 2.2.2@release-26.05
  - 2.2.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606483

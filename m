From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xastir through 2.2.6 Stack Buffer Overflow via Server Port Callsign in doHash
Date: Wed, 23 Dec 2026 14:47:51 +0000
Message-ID: <606484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606484
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4133)

## [CVE-2026-156927](https://tracker.security.nixos.org/suggestions/by-id/98397) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156927))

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

**Xastir through 2.2.6 Stack Buffer Overflow via Server Port Callsign in doHash**
Xastir through 2.2.6 contains a stack-based buffer overflow in doHash() in src/util.c that allows unauthenticated remote attackers to crash the server by sending an overlong callsign. Attackers can send a callsign longer than 9 characters to the TCP or UDP Server Port 2023 before passcode validation, crashing the server process until it is re-enabled or Xastir restarts.

### References

- https://github.com/Xastir/Xastir/blob/Release-2.2.6/src/util.c#L4047-L4080 (`technical-description`)
- https://github.com/Xastir/Xastir/commit/5fa3edf3e20bade0eda4b46369084845fd897ecc (`patch`)
- [VulnCheck Advisory: Xastir through 2.2.6 Stack Buffer Overflow via Server Port Callsign in doHash](https://www.vulncheck.com/advisories/xastir-through-2.2.6-stack-buffer-overflow-via-server-port-callsign-in-dohash) (`third-party-advisory`)

## Affected packages

- `xastir` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xastir+in%3Atitle))
  - 2.2.4@master
  - 2.2.2@release-26.05
  - 2.2.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606484

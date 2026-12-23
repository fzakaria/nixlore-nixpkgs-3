From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenJPEG OpenJPIP through 2.5.4 NULL Pointer Dereference via recv_ack()
Date: Wed, 23 Dec 2026 14:48:16 +0000
Message-ID: <606488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606488
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4137)

## [CVE-2026-157918](https://tracker.security.nixos.org/suggestions/by-id/99593) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-157918))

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

**OpenJPEG OpenJPIP through 2.5.4 NULL Pointer Dereference via recv_ack()**
OpenJPEG through 2.5.4 contains a NULL pointer dereference vulnerability in the OpenJPIP server's recv_ack() function that passes a NULL receive_stream() result to memcmp(). Remote attackers can open a JPIP channel using auxiliary TCP transport, send the channel ID, then reset the connection before the acknowledgement to crash the server.

### References

- https://github.com/uclouvain/openjpeg#unmaintained-repository (`product`)
- https://github.com/uclouvain/openjpeg/blob/v2.5.4/src/lib/openjpip/sock_manager.c#L120-L141 (`technical-description`)
- https://github.com/uclouvain/openjpeg/blob/v2.5.4/src/lib/openjpip/auxtrans_manager.c#L274-L290 (`technical-description`)
- [VulnCheck Advisory: OpenJPEG OpenJPIP through 2.5.4 NULL Pointer Dereference via recv_ack()](https://www.vulncheck.com/advisories/openjpeg-openjpip-through-2.5.4-null-pointer-dereference-via-recv-ack) (`third-party-advisory`)
- https://medium.com/@harshrajsinghania/three-vulnerabilities-i-found-while-auditing-openjpegs-openjpip-implementation-8b15ee66946e (`technical-description`)

## Affected packages

- `openjpeg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openjpeg+in%3Atitle))
  - 2.5.4@master
  - 2.5.4@release-26.05
  - 2.5.4@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606488

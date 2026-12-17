From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aioquic before 1.8.0 Memory Exhaustion via HTTP/3 QPACK Field Section Decoding
Date: Thu, 17 Dec 2026 12:36:38 +0000
Message-ID: <603717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603717
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4042)

## [CVE-2026-152633](https://tracker.security.nixos.org/suggestions/by-id/94257) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152633))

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

**aioquic before 1.8.0 Memory Exhaustion via HTTP/3 QPACK Field Section Decoding**
aioquic before 1.8.0 contains an uncontrolled resource allocation vulnerability in H3Connection._decode_headers() that allows unauthenticated remote peers to exhaust process memory by sending amplified QPACK field sections. Attackers can insert one large dynamic table entry and reference it thousands of times in HEADERS or PUSH_PROMISE frames to exhaust server or client memory.

### References

- https://github.com/aiortc/aioquic/pull/809 (`patch`, `issue-tracking`)
- https://github.com/aiortc/aioquic/blob/1.8.0/docs/changelog.rst (`release-notes`)
- https://github.com/aiortc/aioquic/commit/960074cf4d80414db1392c4c654d304ee6676408 (`patch`)
- https://github.com/aiortc/aioquic/blob/1.7.0/src/aioquic/h3/connection.py#L720-L736 (`technical-description`)
- [VulnCheck Advisory: aioquic before 1.8.0 Memory Exhaustion via HTTP/3 QPACK Field Section Decoding](https://www.vulncheck.com/advisories/aioquic-before-1.8.0-memory-exhaustion-via-http-3-qpack-field-section-decoding) (`third-party-advisory`)

## Affected packages

- `python313Packages.aioquic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.aioquic+in%3Atitle))
  - 1.3.0@master
  - 1.3.0@release-26.05
  - 1.3.0@release-26.11
- `python314Packages.aioquic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.aioquic+in%3Atitle))
  - 1.3.0@master
  - 1.3.0@release-26.05
  - 1.3.0@release-26.11
- `python313Packages.aioquic_1_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.aioquic_1_2+in%3Atitle))
  - 1.2.0@master
  - 1.2.0@release-26.05
  - 1.2.0@release-26.11
- `python314Packages.aioquic_1_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.aioquic_1_2+in%3Atitle))
  - 1.2.0@master
  - 1.2.0@release-26.05
  - 1.2.0@release-26.11

## Affected package maintainers

@Misaka13514, @SuperSandro2000, @onny

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603717

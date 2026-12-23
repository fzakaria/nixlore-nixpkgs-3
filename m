From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwd 0.13 through 3.12 Heap Out-of-Bounds Write via EAP-TLS Fragment Length Underflow
Date: Wed, 23 Dec 2026 14:47:04 +0000
Message-ID: <606479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606479
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4128)

## [CVE-2026-156847](https://tracker.security.nixos.org/suggestions/by-id/98363) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156847))

**7.1 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**iwd 0.13 through 3.12 Heap Out-of-Bounds Write via EAP-TLS Fragment Length Underflow**
iwd 0.13 through 3.12 contains an integer underflow vulnerability in eap_tls_handle_fragmented_request() that allows rogue network operators to write outside a heap reassembly buffer. Attackers operating a rogue access point or authentication server can send an L-flagged fragment under four bytes before credential checks, corrupting root iwd daemon memory and crashing it.

### References

- https://lore.kernel.org/iwd/179704780344.2433035.9175528578619111859@uc.surf/ (`mailing-list`)
- https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/src/eap-tls-common.c?h=3.12#n474 (`technical-description`)
- https://git.kernel.org/pub/scm/network/wireless/iwd.git/tree/src/eap-tls-common.c?h=3.12#n591 (`technical-description`)
- https://patchwork.kernel.org/project/iwd/patch/179704780344.2433035.9175528578619111859@uc.surf/ (`mailing-list`, `technical-description`)
- [VulnCheck Advisory: iwd 0.13 through 3.12 Heap Out-of-Bounds Write via EAP-TLS Fragment Length Underflow](https://www.vulncheck.com/advisories/iwd-0.13-through-3.12-heap-out-of-bounds-write-via-eap-tls-fragment-length-underflow) (`third-party-advisory`)

## Affected packages

- `iwd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+iwd+in%3Atitle))
  - 3.12@master
  - 3.12@release-26.05
  - 3.12@release-26.11

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606479

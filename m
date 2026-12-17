From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libEtPan through 2.0.1 Improper Certificate Validation in GnuTLS Backend
Date: Thu, 17 Dec 2026 12:38:40 +0000
Message-ID: <603736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603736
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4060)

## [CVE-2026-152982](https://tracker.security.nixos.org/suggestions/by-id/95122) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152982))

**9.1 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**libEtPan through 2.0.1 Improper Certificate Validation in GnuTLS Backend**
libEtPan through 2.0.1 contains an improper certificate validation vulnerability in the GnuTLS backend that accepts any server certificate because ssl_data_new() performs gnutls_handshake() without verifying the peer. On-path attackers can present a self-signed certificate for an unrelated host to intercept IMAP, POP3 and SMTP sessions, capturing passwords, OAuth2 tokens and messages.

### References

- https://github.com/dinhvh/libetpan/pull/474 (`patch`, `issue-tracking`)
- https://github.com/dinhvh/libetpan/blob/2.0.1/src/data-types/mailstream_gnutls.c#L279-L326 (`technical-description`)
- https://github.com/dinhvh/libetpan/blob/2.0.1/src/data-types/mailstream_gnutls.c#L929-L934 (`technical-description`)
- [VulnCheck Advisory: libEtPan through 2.0.1 Improper Certificate Validation in GnuTLS Backend](https://www.vulncheck.com/advisories/libetpan-through-2.0.1-improper-certificate-validation-in-gnutls-backend) (`third-party-advisory`)

## Affected packages

- `libetpan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libetpan+in%3Atitle))
  - 1.10.1@master
  - 1.9.4@release-26.05
  - 1.10.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603736

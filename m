From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenTofu before 1.12.13 and 1.13.0 before 1.13.11 SSH Bastion Host Key Verification Bypass
Date: Wed, 23 Dec 2026 14:42:51 +0000
Message-ID: <606449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606449
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4102)

## [CVE-2026-156109](https://tracker.security.nixos.org/suggestions/by-id/97611) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156109))

**9.0 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**OpenTofu before 1.12.13 and 1.13.0 before 1.13.11 SSH Bastion Host Key Verification Bypass**
OpenTofu before 1.12.13 and 1.13.0 before 1.13.11 does not enforce the configured bastion_host_key in its SSH communicator, because the bastion SSH client configuration is built with the target's host_key instead. Attackers able to impersonate or redirect the bastion endpoint can present a different host key and forward the connection to an attacker-controlled target, receiving provisioner commands and uploaded content.

### References

- [GitHub Security Advisory (GHSA-fcgm-g35j-h6rw)](https://github.com/opentofu/opentofu/security/advisories/GHSA-fcgm-g35j-h6rw) (`vendor-advisory`)
- [VulnCheck Advisory: OpenTofu before 1.12.13 and 1.13.0 before 1.13.11 SSH Bastion Host Key Verification Bypass](https://www.vulncheck.com/advisories/opentofu-before-1.12.13-and-1.13.0-before-1.13.11-ssh-bastion-host-key-verification-bypass) (`third-party-advisory`)

## Affected packages

- `opentofu` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+opentofu+in%3Atitle))
  - 1.13.13@master
  - 1.11.14@release-26.05
  - 1.13.13@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606449

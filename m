From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfdump IPFIX ipfix.c Process_ipfix_option_templates memory leak
Date: Thu, 17 Dec 2026 12:32:02 +0000
Message-ID: <603676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603676
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4002)

## [CVE-2026-150796](https://tracker.security.nixos.org/suggestions/by-id/93149) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150796))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N/E:P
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
- Exploit Maturity (E): POC (P)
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

**nfdump IPFIX ipfix.c Process_ipfix_option_templates memory leak**
A vulnerability was determined in nfdump up to 1.7.10. This impacts the function Process_ipfix_template_add/Process_ipfix_option_templates of the file src/netflow/ipfix.c of the component IPFIX Parser. This manipulation causes memory leak. The attack is possible to be carried out remotely. The exploit has been publicly disclosed and may be utilized. Patch name: b945a322593cccfc00de17f9286d1f1eccf1d507. To fix this issue, it is recommended to deploy a patch.

### References

- [VDB-457148 | nfdump IPFIX ipfix.c Process_ipfix_option_templates memory leak](https://vuldb.com/vuln/457148) (`technical-description`, `vdb-entry`)
- [Submit #1122293 | nfdump <= 1.7.10 Memory Leak](https://vuldb.com/submit/1122293) (`third-party-advisory`)
- [VDB-457148 | CTI Indicators (IOB, IOC, TTP, IOA)](https://vuldb.com/vuln/457148/cti) (`signature`, `permissions-required`)
- [CVE-2026-150796 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-150796) (`third-party-advisory`)
- https://github.com/phaag/nfdump/security/advisories/GHSA-68qf-3r5m-mmqg (`exploit`)
- https://github.com/phaag/nfdump/commit/b945a322593cccfc00de17f9286d1f1eccf1d507 (`patch`)

## Affected packages

- `nfdump` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nfdump+in%3Atitle))
  - 1.7.8@master
  - 1.7.7@release-26.05
  - 1.7.8@release-26.11

## Affected package maintainers

@takikawa

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603676

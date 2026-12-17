From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ownCloud Infinite Scale through 8.2.4 File Extension Policy Bypass via Upload-Metadata
Date: Thu, 17 Dec 2026 12:36:02 +0000
Message-ID: <603709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603709
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4034)

## [CVE-2026-152884](https://tracker.security.nixos.org/suggestions/by-id/93976) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152884))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**ownCloud Infinite Scale through 8.2.4 File Extension Policy Bypass via Upload-Metadata**
ownCloud Infinite Scale (ocis) through 8.2.4 contains a policy bypass vulnerability in the proxy Policies middleware that trusts the client-supplied tus Upload-Metadata filename. Authenticated users with upload permission can send a WebDAV PUT for evil.exe with a harmless.txt metadata filename to bypass administrator-configured file extension policies.

### References

- https://github.com/owncloud/ocis/blob/v8.2.4/services/proxy/pkg/middleware/policies.go#L67-L76 (`technical-description`)
- [VulnCheck Advisory: ownCloud Infinite Scale through 8.2.4 File Extension Policy Bypass via Upload-Metadata](https://www.vulncheck.com/advisories/owncloud-infinite-scale-through-8.2.4-file-extension-policy-bypass-via-upload-metadata) (`third-party-advisory`)

## Affected packages

- `ocis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ocis+in%3Atitle))
  - 5.0.9@release-26.05
- `ocis_5-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ocis_5-bin+in%3Atitle))
  - 5.0.9@master
  - 5.0.9@release-26.05
  - 5.0.9@release-26.11

## Affected package maintainers

@Ramblurr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603709

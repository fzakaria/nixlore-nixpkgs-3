From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-site scripting via model-authored markdown in shinychat
Date: Thu, 17 Dec 2026 12:35:27 +0000
Message-ID: <603700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603700
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4026)

## [CVE-2026-135887](https://tracker.security.nixos.org/suggestions/by-id/93772) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135887))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N/AU:Y/V:D/RE:M/U:Amber
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Automatable (AU): Yes (Y)
- Value Density (V): Diffuse (D)
- Vulnerability Response Effort (RE): Moderate (M)
- Provider Urgency (U): Amber (Amber)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Recovery (R): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Cross-site scripting via model-authored markdown in shinychat**
Improper neutralization of input during web page generation ('cross-site scripting') in the model-authored markdown processor in Posit shinychat for R 0.4.0 before 0.5.1 and shinychat for Python 0.3.0 through 0.7.2 allows a remote attacker to execute script in the application's origin in the browser of a user who views the message, via HTML the attacker induces the model to emit.

### References

- [PSA-2026-0010 - Posit security announcement](https://docs.posit.co/announcements/posts/PSA-2026-0010.html) (`vendor-advisory`)
- [shinychat for R 0.5.1 release notes](https://cran.r-project.org/web/packages/shinychat/news/news.html) (`release-notes`)
- https://github.com/posit-dev/shinychat/blob/main/pkg-py/CHANGELOG.md (`release-notes`)

## Affected packages

- `python313Packages.shinychat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.shinychat+in%3Atitle))
  - 0.3.0@master
  - 0.3.0@release-26.05
  - 0.3.0@release-26.11
- `python314Packages.shinychat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.shinychat+in%3Atitle))
  - 0.3.0@master
  - 0.3.0@release-26.05
  - 0.3.0@release-26.11

## Affected package maintainers

@GaetanLepage

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603700

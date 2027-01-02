From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maigret before 0.6.8 Stored XSS via Site List in /settings
Date: Sat, 02 Jan 2027 13:54:16 +0000
Message-ID: <610618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610618
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0060)

## [CVE-2026-163750](https://tracker.security.nixos.org/suggestions/by-id/104337) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163750))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Maigret before 0.6.8 Stored XSS via Site List in /settings**
Maigret before 0.6.8 contains a stored cross-site scripting vulnerability that allows remote attackers to inject script by saving malicious site names through the unauthenticated POST /settings endpoint. Attackers can use a malicious website to submit a CSRF form with an img onerror payload, which innerHTML renders on every Maigret web UI page.

### References

- https://github.com/soxoj/maigret/pull/3768 (`patch`, `issue-tracking`)
- [maigret v0.6.8 Release Notes](https://github.com/soxoj/maigret/releases/tag/v0.6.8) (`release-notes`)
- [VulnCheck Advisory: Maigret before 0.6.8 Stored XSS via Site List in /settings](https://www.vulncheck.com/advisories/CVE-2026-163750) (`third-party-advisory`)
- https://github.com/soxoj/maigret/blob/v0.6.7/maigret/web/app.py#L579-L581 (`technical-description`)
- https://github.com/soxoj/maigret/commit/923349207d008b9d2e341e341873d56201aa84c9 (`patch`)
- https://github.com/soxoj/maigret/blob/v0.6.7/maigret/web/templates/base.html#L568-L592 (`technical-description`)

## Affected packages

- `maigret` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+maigret+in%3Atitle))
  - 0.6.8@master
  - 0.6.7@release-26.11

## Affected package maintainers

@fabaff, @thtrf

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610618

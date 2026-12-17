From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nono through 0.83.0 Registry Yank Check Bypass via Legacy Namespace
Date: Thu, 17 Dec 2026 12:36:40 +0000
Message-ID: <603718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603718
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4043)

## [CVE-2026-152880](https://tracker.security.nixos.org/suggestions/by-id/94277) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152880))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**nono through 0.83.0 Registry Yank Check Bypass via Legacy Namespace**
nono through 0.83.0 contains a revocation enforcement bypass vulnerability in enforce_official_pack_status that skips registry yank checks for claude packs installed under the legacy always-further namespace. Yanked pack versions, such as compromised ones or those with unsafe policies, continue to load silently because the lockfile lookup only checks the nolabs-ai/claude key.

### References

- https://github.com/nolabs-ai/nono/blob/v0.83.0/crates/nono-cli/src/package_status.rs#L79-L84 (`technical-description`)
- https://github.com/nolabs-ai/nono/blob/v0.83.0/crates/nono-cli/src/package_cmd.rs#L1067-L1068 (`technical-description`)
- https://github.com/nolabs-ai/nono/blob/v0.83.0/crates/nono-cli/src/package_status.rs#L241-L245 (`technical-description`)
- [VulnCheck Advisory: nono through 0.83.0 Registry Yank Check Bypass via Legacy Namespace](https://www.vulncheck.com/advisories/nono-through-0.83.0-registry-yank-check-bypass-via-legacy-namespace) (`third-party-advisory`)

## Affected packages

- `nono` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nono+in%3Atitle))
  - 0.83.0@master
  - 0.61.1@release-26.05
  - 0.82.0@release-26.11

## Affected package maintainers

@06kellyjac

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603718

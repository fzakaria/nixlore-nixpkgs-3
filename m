From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SyncYomi before 1.9.2 Incorrect Authorization via apikey Query Parameter
Date: Sat, 02 Jan 2027 13:48:41 +0000
Message-ID: <610599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610599
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0042)

## [CVE-2026-163489](https://tracker.security.nixos.org/suggestions/by-id/103862) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163489))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**SyncYomi before 1.9.2 Incorrect Authorization via apikey Query Parameter**
SyncYomi before 1.9.2 contains an incorrect authorization vulnerability in its sync API that allows authenticated attackers to access other users' sync data via a shared empty-key library. Attackers holding any valid API key can use the apikey query parameter to read, overwrite or merge sync data stored by other keys or session users.

### References

- [SyncYomi v1.9.2 Release Notes](https://github.com/SyncYomi/SyncYomi/releases/tag/v1.9.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-86x6-f8ww-rjr7)](https://github.com/SyncYomi/SyncYomi/security/advisories/GHSA-86x6-f8ww-rjr7) (`vendor-advisory`)
- https://github.com/SyncYomi/SyncYomi/blob/v1.9.1/internal/http/sync.go#L87-L91 (`technical-description`)
- https://github.com/SyncYomi/SyncYomi/blob/v1.9.1/internal/http/middleware.go#L12-L35 (`technical-description`)
- https://github.com/SyncYomi/SyncYomi/commit/aa7d3dd4b49e9e506402ba56de1c0ea4b845f25f (`patch`)
- [VulnCheck Advisory: SyncYomi before 1.9.2 Incorrect Authorization via apikey Query Parameter](https://www.vulncheck.com/advisories/syncyomi-before-1.9.2-incorrect-authorization-via-apikey-query-parameter) (`third-party-advisory`)

## Affected packages

- `syncyomi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+syncyomi+in%3Atitle))
  - 1.9.1@master
  - 1.1.8@release-26.11

## Affected package maintainers

@eriedaberrie, @MiniHarinn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610599

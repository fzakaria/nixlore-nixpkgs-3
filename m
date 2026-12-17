From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kavita through 0.9.1.4 Missing Authorization in Reader Bookmark Endpoints
Date: Thu, 17 Dec 2026 12:31:11 +0000
Message-ID: <603672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603672
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3998)

## [CVE-2026-150222](https://tracker.security.nixos.org/suggestions/by-id/93068) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150222))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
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
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Kavita through 0.9.1.4 Missing Authorization in Reader Bookmark Endpoints**
Kavita through 0.9.1.4 contains a missing authorization vulnerability in the reader bookmark endpoints that allows authenticated users with the Bookmark role to access series in libraries they have not been granted. The BookmarkPage action in ReaderController (POST /api/reader/bookmark) performs no chapter access check and stores the client-supplied series and chapter IDs, and GetAllBookmarkDtos in UserRepository, used by POST /api/reader/all-bookmarks, does not filter results by library access. Attackers can bookmark a chapter in a restricted library, forcing the server to extract and cache it, and then read that series' metadata and server filesystem path through the bookmark list.

### References

- [Fix Commit: chapter access check in BookmarkPage](https://github.com/Kareadita/Kavita/commit/4a57570c5aee9f36fe176d7f14fbc0fcc7640510) (`patch`)
- [Fix Commit: library access filter in GetAllBookmarkDtos](https://github.com/Kareadita/Kavita/commit/66edcdfccca0672a1a2bc585b1fc3845b0e4218e) (`patch`)
- [Vulnerable code: ReaderController.cs (BookmarkPage)](https://github.com/Kareadita/Kavita/blob/v0.9.1.4/Kavita.Server/Controllers/ReaderController.cs) (`technical-description`)
- [VulnCheck Advisory: Kavita through 0.9.1.4 Missing Authorization in Reader Bookmark Endpoints](https://www.vulncheck.com/advisories/kavita-through-0.9.1.4-missing-authorization-in-reader-bookmark-endpoints) (`third-party-advisory`)

## Affected packages

- `kavita` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kavita+in%3Atitle))
  - 0.9.1.4@master
  - 0.9.0.2@release-26.05
  - 0.9.1.4@release-26.11

## Affected package maintainers

@nevivurn, @Misterio77

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603672

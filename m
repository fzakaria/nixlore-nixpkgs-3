From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZeroClaw through 0.9.0 Path Traversal via Shell Tool URL-Like Arguments
Date: Wed, 23 Dec 2026 14:42:45 +0000
Message-ID: <606448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606448
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4101)

## [CVE-2026-91977](https://tracker.security.nixos.org/suggestions/by-id/97619) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-91977))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**ZeroClaw through 0.9.0 Path Traversal via Shell Tool URL-Like Arguments**
ZeroClaw through 0.9.0 contains a path traversal vulnerability in the shell tool's path check (SecurityPolicy::forbidden_path_argument_impl), which skips any argument containing '://' on the assumption that it is a URL. Attackers who can steer the agent can create a workspace directory such as 'x:' and run allowlisted commands like 'cat x://../../outside/o.txt' to read files outside the workspace or under forbidden_paths without an approval prompt.

### References

- [GitHub Security Advisory (GHSA-c465-588p-7gpc)](https://github.com/zeroclaw-labs/zeroclaw/security/advisories/GHSA-c465-588p-7gpc) (`vendor-advisory`)
- [VulnCheck Advisory: ZeroClaw through 0.9.0 Path Traversal via Shell Tool URL-Like Arguments](https://www.vulncheck.com/advisories/zeroclaw-through-0.9.0-path-traversal-via-shell-tool-url-like-arguments) (`third-party-advisory`)

## Affected packages

- `zeroclaw` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zeroclaw+in%3Atitle))
  - 0.9.0@master
  - 0.7.5@release-26.05
  - 0.8.7@release-26.11

## Affected package maintainers

@nixosclaw

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606448

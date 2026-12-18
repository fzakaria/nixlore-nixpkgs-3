From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphviz before 16.1.3 NULL Pointer Dereference via flat_edges Rank 0 Loop
Date: Fri, 18 Dec 2026 16:33:40 +0000
Message-ID: <604292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604292
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4079)

## [CVE-2025-71489](https://tracker.security.nixos.org/suggestions/by-id/95964) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71489))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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
- Exploit Maturity (E): Not Defined (X)

**Graphviz before 16.1.3 NULL Pointer Dereference via flat_edges Rank 0 Loop**
Graphviz before 16.1.3 contains a NULL pointer dereference vulnerability in the flat_edges function in lib/dotgen/flat.c that assumes the rank-0 node array is NULL-terminated. Attackers can supply a crafted DOT graph combining clusters, subgraphs and nslimit1=0 to crash dot or libgvc-based applications, causing denial of service.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2753 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2754 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.3 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.2/lib/dotgen/flat.c#L276-L280 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/0671a6dd0aac39eb482de05dd41d010893498d06 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.3 NULL Pointer Dereference via flat_edges Rank 0 Loop](https://www.vulncheck.com/advisories/graphviz-before-16.1.3-null-pointer-dereference-via-flat-edges-rank-0-loop) (`third-party-advisory`)

## Affected packages

- `graphviz` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+graphviz+in%3Atitle))
  - 15.1.1@master
  - 12.2.1@release-26.05
  - 15.1.1@release-26.11
- `graphviz-nox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+graphviz-nox+in%3Atitle))
  - 15.1.1@master
  - 12.2.1@release-26.05
  - 15.1.1@release-26.11

## Affected package maintainers

@bjornfor, @7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604292

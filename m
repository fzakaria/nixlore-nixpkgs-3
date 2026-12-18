From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphviz: security issues =< 16.1.3
Date: Fri, 18 Dec 2026 16:33:32 +0000
Message-ID: <604291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604291
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4078)

## [CVE-2025-71484](https://tracker.security.nixos.org/suggestions/by-id/95995) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71484))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Graphviz through 16.1.3 Heap Out-of-Bounds Write in TB_balance**
Graphviz through 16.1.3 contains a heap-based out-of-bounds write vulnerability in the TB_balance function in lib/common/ns.c that lets attackers corrupt heap memory via conflicting rank constraints. Attackers can supply a crafted DOT graph where a rank=min or rank=source subgraph shares a node with a rank=max or rank=sink subgraph, crashing dot or libgvc consumers.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2745 (`issue-tracking`, `exploit`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/lib/common/ns.c#L885-L952 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/lib/dotgen/rank.c#L366-L419 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/4807dd7388fa90dc071f88759f5fdede7b0f35ab (`patch`)
- [VulnCheck Advisory: Graphviz through 16.1.3 Heap Out-of-Bounds Write in TB_balance](https://www.vulncheck.com/advisories/graphviz-through-16.1.3-heap-out-of-bounds-write-in-tb-balance) (`third-party-advisory`)

## [CVE-2025-71493](https://tracker.security.nixos.org/suggestions/by-id/96349) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71493))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Graphviz through 16.1.3 Use-After-Free via collapse_sets in dotgen**
Graphviz through 16.1.3 contains a use-after-free vulnerability in the collapse_sets function in lib/dotgen/rank.c that mishandles ordering of clusters and rank sets sharing a node. Attackers can supply a crafted DOT graph whose cluster precedes a rank=same set containing the same node, causing mincross.c to read a freed rank leader and crash dot or corrupt heap memory.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2760 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/lib/dotgen/rank.c#L331-L343 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/7bc51aef8e4eb615a39bb6552f1af4e88d9524ac (`patch`)
- [VulnCheck Advisory: Graphviz through 16.1.3 Use-After-Free via collapse_sets in dotgen](https://www.vulncheck.com/advisories/graphviz-through-16.1.3-use-after-free-via-collapse-sets-in-dotgen) (`third-party-advisory`)

## [CVE-2025-71501](https://tracker.security.nixos.org/suggestions/by-id/96492) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71501))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**Graphviz through 16.1.3 Heap-based Buffer Overflow via make_new_monotone_poly**
Graphviz through 16.1.3 contains a heap-based buffer overflow vulnerability in the ortho edge router that allows attackers to write out of bounds via invalid trapezoids. Attackers can supply a crafted DOT file with splines=ortho and an extreme node height to corrupt heap memory, crashing dot and potentially executing code.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2784 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/blob/15.1.1/lib/ortho/trapezoid.c#L448 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/lib/ortho/partition.c#L593 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.3/lib/ortho/partition.c#L220-L249 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/3c01aaeb4240e20207752edbbd8aa0059e6f898a (`patch`)
- [VulnCheck Advisory: Graphviz through 16.1.3 Heap-based Buffer Overflow via make_new_monotone_poly](https://www.vulncheck.com/advisories/graphviz-through-16.1.3-heap-based-buffer-overflow-via-make-new-monotone-poly) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604291

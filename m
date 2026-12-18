From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphviz: security issues < 14.1.3
Date: Fri, 18 Dec 2026 16:29:55 +0000
Message-ID: <604285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604285
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4076)

## [CVE-2025-71482](https://tracker.security.nixos.org/suggestions/by-id/96073) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71482))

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

**Graphviz before 14.1.3 Uncontrolled Recursion via dfs_cutval in ns.c**
Graphviz before 14.1.3 contains an uncontrolled recursion vulnerability in the dfs_cutval function in lib/common/ns.c that walks the network simplex spanning tree without depth limits. Attackers can supply a crafted DOT graph with large minlen edge attributes producing a deep spanning tree to exhaust the stack and crash dot or libgvc consumers.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2743 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2749 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2751 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2752 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2782 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/14.1.3 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/14.1.2/lib/common/ns.c#L1067-L1077 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/f13493ea17a3094f81176be5a5dfbb9ce2869ea1 (`patch`)
- [VulnCheck Advisory: Graphviz before 14.1.3 Uncontrolled Recursion via dfs_cutval in ns.c](https://www.vulncheck.com/advisories/graphviz-before-14.1.3-uncontrolled-recursion-via-dfs-cutval-in-ns-c) (`third-party-advisory`)

## [CVE-2025-71490](https://tracker.security.nixos.org/suggestions/by-id/96304) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71490))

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

**Graphviz before 14.1.4 Use-After-Free via dot_concentrate Failure in dot_position**
Graphviz before 14.1.4 contains a use-after-free vulnerability in dot_position in lib/dotgen/position.c that ignores dot_concentrate failures and continues positioning with inconsistent rank lists. Attackers can supply a crafted DOT graph with concentrate=true and clusters to dereference freed pointers, crashing dot or corrupting heap memory.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2755 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2763 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2766 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2767 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/14.1.4 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/14.1.3/lib/dotgen/position.c#L127-L134 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/f3c9e23c98ba9d7498e25f2dec1a98dc3c9b8eb3 (`patch`)
- [VulnCheck Advisory: Graphviz before 14.1.4 Use-After-Free via dot_concentrate Failure in dot_position](https://www.vulncheck.com/advisories/graphviz-before-14.1.4-use-after-free-via-dot-concentrate-failure-in-dot-position) (`third-party-advisory`)

## [CVE-2025-71483](https://tracker.security.nixos.org/suggestions/by-id/96755) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71483))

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

**Graphviz before 14.1.3 Heap Out-of-Bounds Write via agstrcanon_bytes**
Graphviz before 14.1.3 contains a heap-based out-of-bounds write vulnerability in agstrcanon_bytes that allows attackers to overrun a buffer by one byte by omitting space for the terminating NUL. Attackers can supply a crafted DOT graph with an empty HTML-like attribute value written back in DOT format to corrupt heap memory and crash the dot process.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2743 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/14.1.3 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/14.1.2/lib/cgraph/write.c#L209-L244 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/14.1.2/lib/cgraph/agstrcanon.h#L11-L18 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/f96faf64a5b3ebfd474e42e31975c58c1cc3fc68 (`patch`)
- [VulnCheck Advisory: Graphviz before 14.1.3 Heap Out-of-Bounds Write via agstrcanon_bytes](https://www.vulncheck.com/advisories/graphviz-before-14.1.3-heap-out-of-bounds-write-via-agstrcanon-bytes) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604285

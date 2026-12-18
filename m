From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphviz: security issues < 16.1.2
Date: Fri, 18 Dec 2026 16:32:37 +0000
Message-ID: <604290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604290
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4077)

## [CVE-2025-71497](https://tracker.security.nixos.org/suggestions/by-id/95997) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71497))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Graphviz before 16.1.2 Heap-based Out-of-Bounds Read via init_bb_node**
Graphviz before 16.1.2 contains a heap-based out-of-bounds read vulnerability because the dot command calls gvRenderJobs without checking whether gvLayoutJobs failed. Attackers can supply a crafted DOT file placing clustered nodes in a rank=same subgraph, causing init_bb_node to read past node records, crashing dot or leaking heap memory.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2761 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.2 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.1/cmd/dot/dot.c#L67-L74 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.1/lib/common/emit.c#L4071-L4080 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/19b33b581f1b5b5975329fabd260a7f6598cc820 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.2 Heap-based Out-of-Bounds Read via init_bb_node](https://www.vulncheck.com/advisories/graphviz-before-16.1.2-heap-based-out-of-bounds-read-via-init-bb-node) (`third-party-advisory`)

## [CVE-2025-71492](https://tracker.security.nixos.org/suggestions/by-id/96058) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71492))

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

**Graphviz before 16.1.1 NULL Pointer Dereference via set_ycoords Empty Rank**
Graphviz before 16.1.1 contains a NULL pointer dereference vulnerability in set_ycoords in lib/dotgen/position.c that fails to verify the rank below contains a node. Attackers can supply a crafted DOT graph whose clusters and labeled self-loops leave an empty rank to crash dot or libgvc-based applications, causing denial of service.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2759 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/position.c#L778-L783 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/9fca64d0fc904c1b66a854a398220da51da7d73c (`patch`)
- https://gitlab.com/graphviz/graphviz/-/commit/ca3353d80755eaffa79722c58830781b904557f2 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 NULL Pointer Dereference via set_ycoords Empty Rank](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-null-pointer-dereference-via-set-ycoords-empty-rank) (`third-party-advisory`)

## [CVE-2025-71491](https://tracker.security.nixos.org/suggestions/by-id/96090) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71491))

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

**Graphviz before 16.1.1 Integer Overflow via tree_adjust in Network Simplex**
Graphviz before 16.1.1 contains an integer overflow vulnerability in the tree_adjust function in lib/common/ns.c that allows attackers to corrupt node ranks by supplying an extreme nodesep value. Attackers can supply a crafted DOT graph that triggers a NULL pointer dereference in make_flat_adj_edges, crashing dot or libgvc-based applications for denial of service.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2758 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/common/ns.c#L577-L580 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/0195c504daefa5d7c2d39f90985554cca01cf1c0 (`patch`)
- https://gitlab.com/graphviz/graphviz/-/commit/5160029302f410e32d41695fe1476335d1e53067 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Integer Overflow via tree_adjust in Network Simplex](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-integer-overflow-via-tree-adjust-in-network-simplex) (`third-party-advisory`)

## [CVE-2025-71486](https://tracker.security.nixos.org/suggestions/by-id/96474) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71486))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Graphviz before 16.1.1 Heap Out-of-Bounds Read in checkpath via Degenerate Routing Boxes**
Graphviz before 16.1.1 contains a heap-based out-of-bounds read vulnerability in the checkpath function in lib/common/routespl.c that indexes boxes[boxn - 1] after removing all degenerate routing boxes. Attackers can supply a crafted DOT graph with extreme fontsize or node height attributes to crash dot or libgvc consumers and leak memory into edge coordinates.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2747 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2770 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2773 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2774 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2775 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2776 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2778 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2779 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2780 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/common/routespl.c#L635-L652 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/common/routespl.c#L746-L751 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/94719107c67731f8e12806c277623cb6d31a43ad (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Heap Out-of-Bounds Read in checkpath via Degenerate Routing Boxes](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-heap-out-of-bounds-read-in-checkpath-via-degenerate-routing-boxes) (`third-party-advisory`)

## [CVE-2023-54428](https://tracker.security.nixos.org/suggestions/by-id/96626) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2023-54428))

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

**Graphviz before 16.1.1 Use-After-Free via flat_reorder in makeflatedge**
Graphviz before 16.1.1 contains a use-after-free vulnerability in flat_reorder in lib/dotgen/mincross.c that installs an incomplete rank order when clustered flat edges constrain nodes. Attackers can supply a crafted DOT graph with weighted flat edges inside clusters, causing makeflatedge to read freed memory, crashing dot or corrupting heap memory.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2368 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2757 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/work_items/2368 (`exploit`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/mincross.c#L1328-L1371 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/9fb21f5700f80d85bb6315917cce67fd89944645 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Use-After-Free via flat_reorder in makeflatedge](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-use-after-free-via-flat-reorder-in-makeflatedge) (`third-party-advisory`)

## [CVE-2025-71496](https://tracker.security.nixos.org/suggestions/by-id/96698) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71496))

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

**Graphviz before 16.1.1 Heap Buffer Overflow via deriveClusters in attachPos**
Graphviz before 16.1.1 contains a heap buffer overflow vulnerability in deriveClusters in lib/pack/ccomps.c that reuses an ordinary node when a cluster shares its name. Attackers can supply a crafted DOT graph with packmode set and a cluster named like an existing node, causing attachPos to write 8 bytes past a heap allocation during layout.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2768 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2769 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/pack/ccomps.c#L262-L269 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/dotinit.c#L362-L370 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/8ae4fd0a988a3602dad439b71ce6104edafdd961 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Heap Buffer Overflow via deriveClusters in attachPos](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-heap-buffer-overflow-via-deriveclusters-in-attachpos) (`third-party-advisory`)

## [CVE-2025-71485](https://tracker.security.nixos.org/suggestions/by-id/96703) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71485))

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Graphviz before 16.1.2 Heap Out-of-Bounds Read in reallyroutespline**
Graphviz before 16.1.2 contains a heap-based out-of-bounds read vulnerability in the reallyroutespline function in lib/pathplan/route.c that uses an unchecked maxi split index. Attackers can supply a crafted DOT graph with an extreme fontsize attribute to read inps[-1] and inps[-2], crashing dot or libgvc consumers and leaking values into spline coordinates.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2746 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.2 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.1/lib/pathplan/route.c#L127-L143 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/fbd49b34f14b6b4ab69b899b29f66ca0a14da13e (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.2 Heap Out-of-Bounds Read in reallyroutespline](https://www.vulncheck.com/advisories/graphviz-before-16.1.2-heap-out-of-bounds-read-in-reallyroutespline) (`third-party-advisory`)

## [CVE-2025-71494](https://tracker.security.nixos.org/suggestions/by-id/96036) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71494))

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

**Graphviz before 16.1.2 NULL Pointer Dereference via build_ranks**
Graphviz before 16.1.2 contains a NULL pointer dereference vulnerability in build_ranks in lib/dotgen/mincross.c, which walks an empty cluster node list unchecked. Attackers can supply a crafted DOT graph with nested clusters and a rank=same subgraph to crash dot or libgvc-based applications.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2762 (`issue-tracking`, `exploit`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.2 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.1/lib/dotgen/mincross.c#L1226-L1228 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/d4bffbb007c9e1403dcc07ae00b2fadc6794d725 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.2 NULL Pointer Dereference via build_ranks](https://www.vulncheck.com/advisories/graphviz-before-16.1.2-null-pointer-dereference-via-build-ranks) (`third-party-advisory`)

## [CVE-2025-71488](https://tracker.security.nixos.org/suggestions/by-id/95930) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71488))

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

**Graphviz before 16.1.1 Use-After-Free via flat_limits in dot Flat Edge Processing**
Graphviz before 16.1.1 contains a use-after-free vulnerability in the flat_edges function of lib/dotgen/flat.c that allows attackers to access freed heap memory through inconsistent rank creation. Attackers can supply a crafted DOT graph with a labeled flat edge between rank-0 nodes in a rank=same subgraph to crash dot or corrupt heap memory during layout.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2748 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2756 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/flat.c#L104-L110 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/flat.c#L279-L290 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/4e50c9abd08b1ad5e17c2246d53ff9ab15a9b398 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Use-After-Free via flat_limits in dot Flat Edge Processing](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-use-after-free-via-flat-limits-in-dot-flat-edge-processing) (`third-party-advisory`)

## [CVE-2025-71499](https://tracker.security.nixos.org/suggestions/by-id/95933) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71499))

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

**Graphviz before 16.1.1 Heap-based Buffer Overflow via make_aux_edge**
Graphviz before 16.1.1 contains a heap-based buffer overflow vulnerability in the dot layout engine because make_aux_edge in lib/dotgen/position.c clamps overlong auxiliary edge lengths instead of failing. Attackers can supply a crafted DOT file with huge fontsize or height values to trigger integer overflow and out-of-bounds heap reads and writes, crashing the process with potential code execution.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2771 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2772 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2777 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/issues/2781 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/position.c#L183-L199 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/73c1fd4d19bebb9d26fe02bdfcf5b131c7d41816 (`patch`)
- https://gitlab.com/graphviz/graphviz/-/commit/f86899fcc07151562135b9c65343c0cd8b50c902 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Heap-based Buffer Overflow via make_aux_edge](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-heap-based-buffer-overflow-via-make-aux-edge) (`third-party-advisory`)

## [CVE-2025-71498](https://tracker.security.nixos.org/suggestions/by-id/96088) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71498))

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

**Graphviz before 16.1.2 NULL Pointer Dereference via conc_slope**
Graphviz before 16.1.2 contains a NULL pointer dereference vulnerability in conc_slope in lib/common/splines.c that reads edge lists without checking the node has edges. Attackers can supply a crafted DOT file with concentrate=true to crash dot or any application laying out the graph with libgvc.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2764 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.2 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.1/lib/common/splines.c#L295-L312 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/1543655259169584c8e1f53d6688a33f856fbd3f (`patch`)
- https://gitlab.com/graphviz/graphviz/-/commit/fe5ff99a67a5879075ad12e4074a7ba011018043 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.2 NULL Pointer Dereference via conc_slope](https://www.vulncheck.com/advisories/graphviz-before-16.1.2-null-pointer-dereference-via-conc-slope) (`third-party-advisory`)

## [CVE-2025-71495](https://tracker.security.nixos.org/suggestions/by-id/96269) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71495))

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

**Graphviz before 16.1.1 NULL Pointer Dereference via straight_len**
Graphviz before 16.1.1 contains a NULL pointer dereference vulnerability in straight_len in lib/dotgen/dotsplines.c that follows virtual node chains without checking for output edges. Attackers can supply a crafted DOT graph using invalid record ports with concentrate=true inside a cluster to crash dot or libgvc applications.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2765 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/dotgen/dotsplines.c#L2031-L2037 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/5649d079c50b9511c0ea34d1ea30893afd83ecc5 (`patch`)
- https://gitlab.com/graphviz/graphviz/-/commit/a79e425883513420323269e15acbaba80c8c5ea7 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 NULL Pointer Dereference via straight_len](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-null-pointer-dereference-via-straight-len) (`third-party-advisory`)

## [CVE-2025-71500](https://tracker.security.nixos.org/suggestions/by-id/96500) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-71500))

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

**Graphviz before 16.1.1 Heap-based Buffer Overflow via make_new_monotone_poly**
Graphviz before 16.1.1 contains a heap-based buffer overflow in the ortho edge router, where make_new_monotone_poly writes past fixed four-element vnext and vpos arrays. Attackers can supply a crafted DOT graph with splines=ortho and extremely large node height to corrupt heap memory, crashing the process or potentially executing code.

### References

- https://gitlab.com/graphviz/graphviz/-/issues/2783 (`issue-tracking`)
- https://gitlab.com/graphviz/graphviz/-/releases/16.1.1 (`release-notes`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/ortho/partition.c#L64-L70 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/blob/16.1.0/lib/ortho/partition.c#L243-L289 (`technical-description`)
- https://gitlab.com/graphviz/graphviz/-/commit/9ac4b9e3d25c7aef1bf0c31b802e825e8a666b85 (`patch`)
- [VulnCheck Advisory: Graphviz before 16.1.1 Heap-based Buffer Overflow via make_new_monotone_poly](https://www.vulncheck.com/advisories/graphviz-before-16.1.1-heap-based-buffer-overflow-via-make-new-monotone-poly) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/604290

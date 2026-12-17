From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC MP4Box through 26.07.0 NULL Pointer Dereference via gf_node_replace_child
Date: Thu, 17 Dec 2026 12:37:42 +0000
Message-ID: <603725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603725
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4049)

## [CVE-2026-152919](https://tracker.security.nixos.org/suggestions/by-id/94594) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152919))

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

**GPAC MP4Box through 26.07.0 NULL Pointer Dereference via gf_node_replace_child**
GPAC MP4Box through 26.07.0 contains a NULL pointer dereference vulnerability in gf_node_replace_child() that allows attackers to crash the application by supplying a crafted XMT scene. Attackers can trigger an indexed Replace command targeting an MFNode field with a NULL child node, causing an unchecked dereference and denial of service.

### References

- https://github.com/gpac/gpac/issues/4142 (`issue-tracking`)
- https://github.com/gpac/gpac/commit/d61668af61986652ec1951ac9a31c66075efbf77 (`patch`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/scenegraph/commands.c#L341-L345 (`technical-description`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/scenegraph/base_scenegraph.c#L2459-L2473 (`technical-description`)
- [VulnCheck Advisory: GPAC MP4Box through 26.07.0 NULL Pointer Dereference via gf_node_replace_child](https://www.vulncheck.com/advisories/gpac-mp4box-through-26.07.0-null-pointer-dereference-via-gf-node-replace-child) (`third-party-advisory`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.05
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-11-18@master
  - 26.07.0-unstable-2026-08-04@release-26.05
  - 26.07.0-unstable-2026-11-18@release-26.11

## Affected package maintainers

@mgdelacroix, @thesn10

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603725

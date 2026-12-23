From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redis 8.0.0 through 8.12.2 Use-After-Free via Vector Set RESTORE
Date: Wed, 23 Dec 2026 14:48:02 +0000
Message-ID: <606486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606486
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4135)

## [CVE-2026-156562](https://tracker.security.nixos.org/suggestions/by-id/98575) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156562))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**Redis 8.0.0 through 8.12.2 Use-After-Free via Vector Set RESTORE**
Redis 8.0.0 through 8.12.2 contains a use-after-free vulnerability in Vector Sets RDB deserialization that accepts duplicate HNSW node IDs in serialized payloads. Authenticated attackers can RESTORE a crafted payload, remove a node with VREM, then dereference the stale link with VLINKS to crash the server.

### References

- https://github.com/redis/redis/issues/15385 (`issue-tracking`)
- https://github.com/redis/redis/blob/8.12.2/modules/vector-sets/hnsw.c#L2593-L2625 (`technical-description`)
- https://github.com/redis/redis/blob/8.12.2/modules/vector-sets/hnsw.c#L2771-L2783 (`technical-description`)
- https://github.com/redis/redis/blob/8.12.2/modules/vector-sets/vset.c#L2145-L2162 (`technical-description`)
- [VulnCheck Advisory: Redis 8.0.0 through 8.12.2 Use-After-Free via Vector Set RESTORE](https://www.vulncheck.com/advisories/redis-8.0.0-through-8.12.2-use-after-free-via-vector-set-restore) (`third-party-advisory`)

## Affected packages

- `redis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+redis+in%3Atitle))
  - 8.12.2@master
  - 8.8.6@release-26.05
  - 8.10.5@release-26.11

## Affected package maintainers

@kybe236, @MiniHarinn, @Hythera, @debtquity

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606486

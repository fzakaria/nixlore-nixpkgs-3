From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitmagnet 0.1.0 through 0.10.0 Denial of Service via DHT NodeAddr
Date: Wed, 23 Dec 2026 14:46:40 +0000
Message-ID: <606476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606476
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4125)

## [CVE-2026-156779](https://tracker.security.nixos.org/suggestions/by-id/98435) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156779))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**bitmagnet 0.1.0 through 0.10.0 Denial of Service via DHT NodeAddr**
bitmagnet 0.1.0 through 0.10.0 contains an improper quantity validation vulnerability in NodeAddr.UnmarshalBinary() that allocates a negative slice length without checking input holds at least two bytes. Unauthenticated remote attackers can send a single crafted bencoded datagram to the DHT port to trigger an unrecovered panic that terminates the process.

### References

- https://github.com/bitmagnet-io/bitmagnet/issues/537 (`issue-tracking`)
- https://github.com/bitmagnet-io/bitmagnet/blob/v0.10.0/internal/protocol/dht/nodeaddr.go#L34-L48 (`technical-description`)
- https://github.com/bitmagnet-io/bitmagnet/blob/v0.10.0/internal/protocol/dht/server/server.go#L88-L93 (`technical-description`)
- [VulnCheck Advisory: bitmagnet 0.1.0 through 0.10.0 Denial of Service via DHT NodeAddr](https://www.vulncheck.com/advisories/bitmagnet-0.1.0-through-0.10.0-denial-of-service-via-dht-nodeaddr) (`third-party-advisory`)

## Affected packages

- `bitmagnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bitmagnet+in%3Atitle))
  - 0.10.0@master
  - 0.10.0@release-26.05
  - 0.10.0@release-26.11

## Affected package maintainers

@viraptor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606476

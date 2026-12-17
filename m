From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teleport 17.2.0 before 19.0.0 Memory Exhaustion via Unbounded Buffering in Git Push Auditing
Date: Thu, 17 Dec 2026 12:36:56 +0000
Message-ID: <603720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603720
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4045)

## [CVE-2026-150016](https://tracker.security.nixos.org/suggestions/by-id/94470) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150016))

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

**Teleport 17.2.0 before 19.0.0 Memory Exhaustion via Unbounded Buffering in Git Push Auditing**
Teleport 17.2.0 before 19.0.0 buffers git push data without a size limit when auditing git commands sent through its Git proxy. The push command recorder in lib/srv/git/audit.go appends every write of the git-receive-pack stream to an in-memory buffer and only stops once a write ends with a flush-pkt. Writes are arbitrary chunks of the stream, so a client that sends the flush-pkt together with the start of the packfile, or sends a large amount of data before the flush-pkt, makes the recorder keep the whole push in memory. An authenticated user who is allowed to push through the Git proxy can exhaust the memory of the Teleport process.

### References

- https://github.com/gravitational/teleport/blob/branch/v19/CHANGELOG.md
- https://github.com/gravitational/teleport/commit/926d0297dc684649d812c0a83e9d2688cee9322b

## Affected packages

- `teleport` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11
- `teleport_17` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_17+in%3Atitle))
  - 17.7.26@release-26.05
- `teleport_18` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+teleport_18+in%3Atitle))
  - 18.10.0@master
  - 18.10.0@release-26.05
  - 18.10.0@release-26.11

## Affected package maintainers

@arianvp, @andersk, @sigma, @techknowlogick, @justinas, @tomberek, @JuliusFreudenberger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603720

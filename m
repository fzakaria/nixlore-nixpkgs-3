From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.aioquic: security issues < 1.11.0
Date: Sat, 02 Jan 2027 13:48:28 +0000
Message-ID: <610598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610598
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0041)

## [CVE-2026-163683](https://tracker.security.nixos.org/suggestions/by-id/103873) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163683))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**aioquic before 1.11.0 Session Ticket Injection via CRYPTO Frames in Initial Packets**
aioquic before 1.11.0 contains an insufficient verification of data authenticity vulnerability in QuicConnection._handle_crypto_frame() that passes CRYPTO frame data to TLS without checking encryption level. On-path attackers can derive Initial keys and append a forged Initial packet carrying a NewSessionTicket, causing clients to store it, enabling connection linking and defeating session resumption and 0-RTT.

### References

- https://pypi.org/project/aioquic/1.11.0/ (`release-notes`)
- [GitHub Security Advisory (GHSA-v7wm-qh48-gvw7)](https://github.com/aiortc/aioquic/security/advisories/GHSA-v7wm-qh48-gvw7) (`vendor-advisory`)
- https://github.com/aiortc/aioquic/commit/438cec9a031580a69106bae2dd3bec3c1288719f (`patch`)
- https://github.com/aiortc/aioquic/blob/1.10.0/src/aioquic/quic/connection.py#L2573-L2627 (`technical-description`)
- [VulnCheck Advisory: aioquic before 1.11.0 Session Ticket Injection via CRYPTO Frames in Initial Packets](https://www.vulncheck.com/advisories/aioquic-before-1.11.0-session-ticket-injection-via-crypto-frames-in-initial-packets) (`third-party-advisory`)

## [CVE-2026-163658](https://tracker.security.nixos.org/suggestions/by-id/103962) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163658))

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

**aioquic before 1.11.0 Memory Exhaustion via Out-of-Order CRYPTO and STREAM Frames**
aiortc aioquic before 1.11.0 contains an allocation of resources without limits vulnerability in QuicStreamReceiver.handle_frame() that zero-fills gaps before out-of-order CRYPTO and STREAM frame offsets. Unauthenticated remote peers can send small packets with 1-byte frames at large offsets to force 512 KiB to 1 MiB allocations per connection, exhausting process memory.

### References

- https://pypi.org/project/aioquic/1.11.0/ (`release-notes`)
- [GitHub Security Advisory (GHSA-gfgx-cqfw-xxpj)](https://github.com/aiortc/aioquic/security/advisories/GHSA-gfgx-cqfw-xxpj) (`vendor-advisory`)
- https://github.com/aiortc/aioquic/blob/1.10.0/src/aioquic/quic/stream.py#L96-L150 (`technical-description`)
- https://github.com/aiortc/aioquic/commit/c8b052be2f903df39194a06ed8e0f5e73773f999 (`patch`)
- [VulnCheck Advisory: aioquic before 1.11.0 Memory Exhaustion via Out-of-Order CRYPTO and STREAM Frames](https://www.vulncheck.com/advisories/aioquic-before-1.11.0-memory-exhaustion-via-out-of-order-crypto-and-stream-frames) (`third-party-advisory`)

## Affected packages

- `python313Packages.aioquic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.aioquic+in%3Atitle))
  - 1.9.3@release-26.11
- `python314Packages.aioquic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.aioquic+in%3Atitle))
  - 1.9.3@master
  - 1.9.3@release-26.11
- `python315Packages.aioquic` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.aioquic+in%3Atitle))
  - 1.9.3@master

## Affected package maintainers

@onny

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610598

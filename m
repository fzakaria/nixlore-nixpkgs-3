From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remote Code Execution and Denial of Service in gRPC Python (grpcio) AsyncIO Server
Date: Thu, 17 Dec 2026 12:38:37 +0000
Message-ID: <603735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603735
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4059)

## [CVE-2026-149818](https://tracker.security.nixos.org/suggestions/by-id/95077) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149818))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Remote Code Execution and Denial of Service in gRPC Python (grpcio) AsyncIO Server**
A use after free and an uncaught exception in the AsyncIO server (grpc.aio) of gRPC Python (grpcio) allow a remote attacker who can connect to the server to cause a denial of service and, on servers with registered methods, memory corruption that can lead to remote code execution, via an HTTP/2 request whose :path header (the method name) is not valid UTF-8. The request is processed before server interceptors and handlers run, including any authentication they perform. Turning the memory corruption into code execution also requires other RPCs that the attacker has open on the same server.

### References

- https://github.com/grpc/grpc/security/advisories/GHSA-7cp4-9h55-9589 (`vendor-advisory`)
- https://github.com/grpc/grpc/commit/2bed7b30629f078bd24d29658aef6d585d754b30 (`patch`)

## Affected packages

- `python313Packages.grpcio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.grpcio+in%3Atitle))
  - 1.85.1@master
  - 1.80.0@release-26.05
  - 1.85.1@release-26.11
- `python314Packages.grpcio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.grpcio+in%3Atitle))
  - 1.85.1@master
  - 1.80.0@release-26.05
  - 1.85.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603735

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastavro before 1.16.0 Memory Exhaustion via Zero-Byte Array Items in read_array()
Date: Sat, 02 Jan 2027 13:55:07 +0000
Message-ID: <610626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610626
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0068)

## [CVE-2026-163770](https://tracker.security.nixos.org/suggestions/by-id/104459) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163770))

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

**fastavro before 1.16.0 Memory Exhaustion via Zero-Byte Array Items in read_array()**
fastavro before 1.16.0 contains an allocation of resources without limits vulnerability in read_array() that trusts the 64-bit block count from Avro data. Attackers can supply a few-byte payload with null or fieldless record array items via schemaless_reader() or reader() to exhaust memory and cause denial of service.

### References

- https://github.com/fastavro/fastavro/issues/975 (`issue-tracking`)
- [VulnCheck Advisory: fastavro before 1.16.0 Memory Exhaustion via Zero-Byte Array Items in read_array()](https://www.vulncheck.com/advisories/CVE-2026-163770) (`third-party-advisory`)
- [fastavro 1.16.0 Release Notes](https://github.com/fastavro/fastavro/releases/tag/1.16.0) (`release-notes`)
- https://github.com/fastavro/fastavro/blob/1.15.0/fastavro/_read.pyx#L450-L500 (`technical-description`)
- https://github.com/fastavro/fastavro/commit/009d52848b2bdd9bce17e3b17829aec1ef51d606 (`patch`)

## Affected packages

- `python313Packages.fastavro` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.fastavro+in%3Atitle))
  - 1.12.2@release-26.11
- `python314Packages.fastavro` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.fastavro+in%3Atitle))
  - 1.12.2@master
  - 1.12.2@release-26.11
- `python315Packages.fastavro` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python315Packages.fastavro+in%3Atitle))
  - 1.12.2@master

## Affected package maintainers

@samuela

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610626

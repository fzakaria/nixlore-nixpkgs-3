From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bark-server 2.1.9 before 2.4.2 Denial of Service via Non-String group in Batch Push
Date: Sat, 02 Jan 2027 13:45:51 +0000
Message-ID: <610589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610589
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0032)

## [CVE-2026-163641](https://tracker.security.nixos.org/suggestions/by-id/103715) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163641))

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

**bark-server 2.1.9 before 2.4.2 Denial of Service via Non-String group in Batch Push**
bark-server 2.1.9 before 2.4.2 contains an uncaught exception vulnerability in Push() that allows unauthenticated attackers to crash the server by sending a non-string group value. Attackers can register a device key via the open /register endpoint and send a batch push with device_keys and a numeric group, triggering an unrecovered goroutine panic that terminates the server process.

### References

- https://github.com/Finb/bark-server/issues/350 (`issue-tracking`)
- [bark-server v2.4.2 Release Notes](https://github.com/Finb/bark-server/releases/tag/v2.4.2) (`release-notes`)
- https://github.com/Finb/bark-server/blob/v2.4.1/apns/apns.go#L123-L126 (`technical-description`)
- https://github.com/Finb/bark-server/blob/v2.4.1/route_push.go#L155-L171 (`technical-description`)
- https://github.com/Finb/bark-server/commit/a0ee81bd96c271cb344a1b779f30a85444a19937 (`patch`)
- [VulnCheck Advisory: bark-server 2.1.9 before 2.4.2 Denial of Service via Non-String group in Batch Push](https://www.vulncheck.com/advisories/bark-server-2.1.9-before-2.4.2-denial-of-service-via-non-string-group-in-batch-push) (`third-party-advisory`)

## Affected packages

- `bark-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bark-server+in%3Atitle))
  - 2.4.1@master
  - 2.4.1@release-26.11

## Affected package maintainers

@Moraxyc

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610589

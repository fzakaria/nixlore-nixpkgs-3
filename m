From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: t1utils through 1.42 Integer Overflow via t1disasm eexec_line() Charstring Length
Date: Thu, 17 Dec 2026 12:38:48 +0000
Message-ID: <603738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603738
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4062)

## [CVE-2026-154163](https://tracker.security.nixos.org/suggestions/by-id/95298) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154163))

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

**t1utils through 1.42 Integer Overflow via t1disasm eexec_line() Charstring Length**
t1utils through 1.42 contains a signed integer overflow vulnerability in eexec_line() in t1disasm.c that allows attackers to bypass the charstring length check with an oversized cs_len value. Attackers can supply a crafted Type 1 .pfa or .pfb font file so decrypt_charstring() reads and writes beyond the 1024-byte line buffer, crashing the process.

### References

- https://github.com/kohler/t1utils/blob/v1.42/t1disasm.c#L388-L403 (`technical-description`)
- https://github.com/kohler/t1utils/commit/1f974b6fa7fdef329241a420017fea93690dd64a (`patch`)
- https://github.com/kohler/t1utils/commit/b9fb66bfadc325b6fa0d1971bda5138801cfa4e9 (`patch`)
- [VulnCheck Advisory: t1utils through 1.42 Integer Overflow via t1disasm eexec_line() Charstring Length](https://www.vulncheck.com/advisories/t1utils-through-1.42-integer-overflow-via-t1disasm-eexec-line-charstring-length) (`third-party-advisory`)

## Affected packages

- `t1utils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+t1utils+in%3Atitle))
  - 1.42@master
  - 1.42@release-26.05
  - 1.42@release-26.11

## Affected package maintainers

@bjornfor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603738

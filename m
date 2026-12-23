From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfdump: security issues < 1.7.9
Date: Wed, 23 Dec 2026 11:35:23 +0000
Message-ID: <606370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606370
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4090)

## [CVE-2026-94559](https://tracker.security.nixos.org/suggestions/by-id/98638) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-94559))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**nfdump: Malformed appendix block causes an excessive loop and log-flood denial of service**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. In versions 1.7.8 and earlier, when nfdump opens a malformed capture file, its appendix parser trusts the record count and sizes without verifying that the records fit in their enclosing block. A zero-length record can leave the parser cursor unchanged, causing excessive processing and repeated error logging that deny service. Version 1.7.9 fixes the issue.

### References

- [https://github.com/phaag/nfdump/security/advisories/GHSA-7vhp-748h-jjx6](https://github.com/phaag/nfdump/security/advisories/GHSA-7vhp-748h-jjx6) (`x_refsource_CONFIRM`)
- [https://github.com/phaag/nfdump/commit/0b0f40eab02fecdc26e64b9b130c420bb13f3c9e](https://github.com/phaag/nfdump/commit/0b0f40eab02fecdc26e64b9b130c420bb13f3c9e) (`x_refsource_MISC`)

## [CVE-2026-94552](https://tracker.security.nixos.org/suggestions/by-id/98674) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-94552))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**nfdump: Unauthenticated IPFIX Options Template length wrap leads to remote SIGFPE in nfcapd**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. Prior to version 1.7.9, `nfcapd` accepts an IPFIX Options Template whose attacker-controlled field lengths make the 16-bit cumulative record offset wrap from 65,535 to zero. A second IPFIX data set selecting that template reaches an integer division by the wrapped `optionSize` before the existing zero check. The process terminates with `SIGFPE`. The trigger consists of two UDP datagrams, 34 and 21 bytes. No authentication, local account, file upload, or collector-operator action is required after the listener accepts the exporter's source address. The same root cause reaches two handlers: NBAR option data and interface-name option data. There is no evidence of memory corruption, data disclosure, or code execution. The proven impact is repeatable denial of service of the collector process. Version 1.7.9 contains a patch.

### References

- [https://github.com/phaag/nfdump/releases/tag/v1.7.9](https://github.com/phaag/nfdump/releases/tag/v1.7.9) (`x_refsource_MISC`)
- [https://github.com/phaag/nfdump/security/advisories/GHSA-9q9x-c3p9-pp6r](https://github.com/phaag/nfdump/security/advisories/GHSA-9q9x-c3p9-pp6r) (`exploit`, `x_refsource_CONFIRM`)

## [CVE-2026-94557](https://tracker.security.nixos.org/suggestions/by-id/98378) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-94557))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**nfdump: Heap out-of-bounds read parsing the interface/VRF name array record**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. In versions 1.7.8 and earlier, when nfdump reads a malformed capture file, its interface-name and VRF-name array parsers trust record-supplied element counts and sizes without checking the array against the available data. The resulting heap out-of-bounds read can crash the file reader. Version 1.7.9 fixes the issue.

### References

- [https://github.com/phaag/nfdump/releases/tag/v1.7.9](https://github.com/phaag/nfdump/releases/tag/v1.7.9) (`x_refsource_MISC`)
- [https://github.com/phaag/nfdump/security/advisories/GHSA-qrg4-hf97-rg7g](https://github.com/phaag/nfdump/security/advisories/GHSA-qrg4-hf97-rg7g) (`x_refsource_CONFIRM`)
- [https://github.com/phaag/nfdump/commit/d74449673e136aba2b3983bcd28e50a54b368aec](https://github.com/phaag/nfdump/commit/d74449673e136aba2b3983bcd28e50a54b368aec) (`x_refsource_MISC`)

## [CVE-2026-94558](https://tracker.security.nixos.org/suggestions/by-id/98093) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-94558))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**nfdump: Legacy v1-layout file header ident field causes stack out-of-bounds read**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. In versions 1.7.8 and earlier, when nfdump reads an untrusted legacy layout-v1 capture file, it treats the fixed-width identification field as a NUL-terminated string without checking for a terminator. An unterminated field can cause a stack out-of-bounds read and crash the reader. Version 1.7.9 fixes the issue.

### References

- [https://github.com/phaag/nfdump/releases/tag/v1.7.9](https://github.com/phaag/nfdump/releases/tag/v1.7.9) (`x_refsource_MISC`)
- [https://github.com/phaag/nfdump/security/advisories/GHSA-jfw9-v5p4-pxw2](https://github.com/phaag/nfdump/security/advisories/GHSA-jfw9-v5p4-pxw2) (`x_refsource_CONFIRM`)
- [https://github.com/phaag/nfdump/commit/7069cfc993f27cdf3b2a2a77b024e3986415ca6d](https://github.com/phaag/nfdump/commit/7069cfc993f27cdf3b2a2a77b024e3986415ca6d) (`x_refsource_MISC`)

## Affected packages

- `nfdump` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nfdump+in%3Atitle))
  - 1.7.8@master
  - 1.7.7@release-26.05
  - 1.7.8@release-26.11

## Affected package maintainers

@takikawa

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606370

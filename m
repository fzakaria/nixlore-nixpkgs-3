From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfdump: security issues < 1.7.9
Date: Wed, 23 Dec 2026 14:40:36 +0000
Message-ID: <606445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606445
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4098)

## [CVE-2026-94554](https://tracker.security.nixos.org/suggestions/by-id/97360) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-94554))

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

**nfdump: Unauthenticated IPFIX subTemplateMultiList zero-size entry causes CPU exhaustion in nfcapd**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. In versions on the 1.7.x branch prior to 1.7.9, nfdump's nfcapd collector accepts a zero-size entry in an IPFIX subTemplateMultiList without checking that the parsing loop advances. An unauthenticated exporter whose traffic the listener accepts can leave the collector spinning indefinitely and exhaust a CPU core while the process remains alive. Version 1.7.9 is listed as patched.

### References

- [https://github.com/phaag/nfdump/releases/tag/v1.7.9](https://github.com/phaag/nfdump/releases/tag/v1.7.9) (`x_refsource_MISC`)
- [https://github.com/phaag/nfdump/security/advisories/GHSA-4x68-h7hg-9gh4](https://github.com/phaag/nfdump/security/advisories/GHSA-4x68-h7hg-9gh4) (`x_refsource_CONFIRM`, `exploit`)

## [CVE-2026-102694](https://tracker.security.nixos.org/suggestions/by-id/99883) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102694))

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

**nfdump: NULL pointer dereference in NetFlow v9 sub-template sequencer traversal**
nfdump is a suite of tools for collecting, processing, and analyzing NetFlow, IPFIX, and sFlow data from network devices. In versions 1.7.8 and earlier, the nfdump suite's nfcapd collector accepts IPFIX sub-template field types in NetFlow v9 templates and dispatches them to a sequencer that expects links NetFlow v9 does not initialize. An unauthenticated sender who can reach the collector can cause a null-pointer dereference and stop flow collection. The circular sequencer list is initialized only on the IPFIX path. Version 1.7.9 fixes the issue.

### References

- [https://github.com/phaag/nfdump/releases#release-v1.7.9](https://github.com/phaag/nfdump/releases#release-v1.7.9) (`x_refsource_MISC`)
- [https://github.com/phaag/nfdump/security/advisories/GHSA-hrq2-gcm6-vcqg](https://github.com/phaag/nfdump/security/advisories/GHSA-hrq2-gcm6-vcqg) (`x_refsource_CONFIRM`)
- [https://github.com/phaag/nfdump/commit/2022a246ad749b9e7b2bc73e607f36142e72a785](https://github.com/phaag/nfdump/commit/2022a246ad749b9e7b2bc73e607f36142e72a785) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606445

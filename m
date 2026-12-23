From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tcpreplay: Heap Buffer Overflow via Negative Fragment/Segment Size in fragroute tcp_seg/ip_frag Modules
Date: Wed, 23 Dec 2026 14:49:34 +0000
Message-ID: <606499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606499
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4148)

## [CVE-2026-102746](https://tracker.security.nixos.org/suggestions/by-id/99739) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102746))

**8.4 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Tcpreplay: Heap Buffer Overflow via Negative Fragment/Segment Size in fragroute tcp_seg/ip_frag Modules**
Tcpreplay is a suite of pcap tools for *NIX and Windows. In versions 4.5.4 and earlier, and version 4.6.0-beta1, the Fragroute TCP segmentation and IP fragmentation modules accept negative sizes from a rules file and later use them as unsigned copy lengths. An attacker who can influence the rules supplied to a Fragroute-enabled build can cause heap corruption and a process crash when it processes applicable traffic. The fault results from the signed-to-unsigned conversion, not from malicious packet contents. Versions 4.5.5 and 4.6.0-beta2 fix the issue.

### References

- [https://github.com/appneta/tcpreplay/releases/tag/v4.5.5](https://github.com/appneta/tcpreplay/releases/tag/v4.5.5) (`x_refsource_MISC`)
- [https://github.com/appneta/tcpreplay/releases/tag/v4.6.0-beta2](https://github.com/appneta/tcpreplay/releases/tag/v4.6.0-beta2) (`x_refsource_MISC`)
- [https://github.com/appneta/tcpreplay/security/advisories/GHSA-27v4-xhfx-g2rx](https://github.com/appneta/tcpreplay/security/advisories/GHSA-27v4-xhfx-g2rx) (`x_refsource_CONFIRM`)
- [https://github.com/appneta/tcpreplay/commit/7f614de219029daaf00cf597c2127f6d5a751b3e](https://github.com/appneta/tcpreplay/commit/7f614de219029daaf00cf597c2127f6d5a751b3e) (`x_refsource_MISC`)
- [https://github.com/appneta/tcpreplay/commit/bea131873c3884f7706a39b4a902d2e3a8a1a5c7](https://github.com/appneta/tcpreplay/commit/bea131873c3884f7706a39b4a902d2e3a8a1a5c7) (`x_refsource_MISC`)

## Affected packages

- `tcpreplay` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tcpreplay+in%3Atitle))
  - 4.6.1@master
  - 4.5.2@release-26.05
  - 4.6.1@release-26.11

## Affected package maintainers

@proteansec

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606499

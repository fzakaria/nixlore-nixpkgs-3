From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluez: bluez: heap-based out-of-bounds write in avrcp browsing response generation
Date: Wed, 23 Dec 2026 14:49:53 +0000
Message-ID: <606504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606504
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4153)

## [CVE-2026-156494](https://tracker.security.nixos.org/suggestions/by-id/99862) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156494))

**8.1 HIGH** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Bluez: bluez: heap-based out-of-bounds write in avrcp browsing response generation**
A flaw was found in bluez. An attacker within Bluetooth range can trigger a heap-based buffer overflow during Audio/Video Remote Control Profile (AVRCP) browsing response processing due to missing buffer size validation. Successful exploitation can crash the Bluetooth service, leading to a denial of service, or potentially allow arbitrary code execution.

### References

- [RHBZ#2604055](https://bugzilla.redhat.com/show_bug.cgi?id=2604055) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-156494 (`vdb-entry`, `x_refsource_REDHAT`)

## Affected packages

- `bluez` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bluez+in%3Atitle))
  - 5.87@master
  - 5.86@release-26.05
  - 5.87@release-26.11
- `bluez5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bluez5+in%3Atitle))
  - 5.87@master
  - 5.86@release-26.05
  - 5.87@release-26.11
- `bluez-experimental` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bluez-experimental+in%3Atitle))
  - 5.87@master
  - 5.86@release-26.05
  - 5.87@release-26.11
- `bluez5-experimental` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bluez5-experimental+in%3Atitle))
  - 5.87@master
  - 5.86@release-26.05
  - 5.87@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606504

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evince: security issues < 48.5
Date: Thu, 17 Dec 2026 12:04:12 +0000
Message-ID: <603656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603656
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3989)

## [CVE-2026-149759](https://tracker.security.nixos.org/suggestions/by-id/92246) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149759))

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Evince: evince: heap out-of-bounds write in dvi pk font decoder**
A flaw was found in the DVI backend of Evince. When decoding packed glyphs from a PK font, attacker-controlled run counts can overflow a signed integer and cause a heap out-of-bounds write. Opening a crafted DVI document with a crafted PK font available on the font search path can lead to a crash or arbitrary code execution.

### References

- [RHBZ#2596483](https://bugzilla.redhat.com/show_bug.cgi?id=2596483) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/evince/-/issues/2169
- https://gitlab.gnome.org/GNOME/evince/-/releases/48.5
- https://access.redhat.com/security/cve/CVE-2026-149759 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/evince/-/commit/d19fae674cbf0b85f4fe825f6d8e2dd3d3b3c598

## [CVE-2026-151718](https://tracker.security.nixos.org/suggestions/by-id/94458) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151718))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Evince: evince: out-of-bounds writes in dvi backend tfm/gf/vf/pk font parsers**
A flaw was found in Evince. The DVI backend’s TFM/OFM, GF, VF, and PK font parsers mishandle attacker-controlled lengths from font files, causing out-of-bounds writes. Opening a crafted DVI document that resolves such a font can crash the application and may lead to memory corruption.

### References

- [RHBZ#2599339](https://bugzilla.redhat.com/show_bug.cgi?id=2599339) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-151718 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/evince/-/commit/2af8b504e
- https://gitlab.gnome.org/GNOME/evince/-/commit/33108259a
- https://gitlab.gnome.org/GNOME/evince/-/commit/b2501fe8c
- https://gitlab.gnome.org/GNOME/evince/-/commit/bc3bb1746
- https://download.gnome.org/sources/evince/48/evince-48.5.news

## [CVE-2026-151237](https://tracker.security.nixos.org/suggestions/by-id/93410) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151237))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Evince: evince: incomplete cve-2026-46529 fix allows argument injection via desktop field codes in ev_spawn**
A flaw was found in Evince. The incomplete fix for CVE-2026-46529 quoted attacker-influenced values passed to ev_spawn(), but g_app_info_create_from_commandline() still expands desktop-entry field codes such as %f before argument splitting, even inside quotes. A crafted document can cause the document path to be substituted unquoted and split into additional arguments when the path contains spaces, enabling argument injection when a user clicks a malicious link.

### References

- [RHBZ#2597839](https://bugzilla.redhat.com/show_bug.cgi?id=2597839) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.gnome.org/GNOME/evince/-/issues/2153
- https://access.redhat.com/security/cve/CVE-2026-151237 (`vdb-entry`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/evince/-/commit/cf6dfa30d
- https://download.gnome.org/sources/evince/48/evince-48.5.news

## Affected packages

- `evince` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+evince+in%3Atitle))
  - 48.4@master
  - 48.4@release-26.05
  - 48.4@release-26.11
- `pantheon.evince` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pantheon.evince+in%3Atitle))
  - 48.4@master
  - 48.4@release-26.05
  - 48.4@release-26.11

## Affected package maintainers

@nekowinston, @theCapypara, @jtojnar, @bobby285271, @thunze, @davidak, @amz-x

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603656

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp: gimp: psd quick-mask path frees alpha channel name without bounds check
Date: Thu, 17 Dec 2026 12:39:32 +0000
Message-ID: <603746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603746
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4070)

## [CVE-2026-154020](https://tracker.security.nixos.org/suggestions/by-id/95653) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154020))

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

**Gimp: gimp: psd quick-mask path frees alpha channel name without bounds check**
A flaw was found in the file-psd plugin in GIMP. When loading a crafted PSD, the quick-mask channel path can read and free an alpha channel name pointer outside the bounds of the alpha_names array. Opening such a file can crash the plug-in.

### References

- [RHBZ#2600569](https://bugzilla.redhat.com/show_bug.cgi?id=2600569) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-154020 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/gimp/-/work_items/17056 (`exploit`)
- https://gitlab.gnome.org/GNOME/gimp/-/commit/0a5a66b34e2d3f0a68d3c1932d544b54fb679a9b

## Affected packages

- `gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimpPlugins.gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimpPlugins.gimp+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp-with-plugins+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11
- `gimp2Plugins.gimp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2Plugins.gimp+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp2-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp2-with-plugins+in%3Atitle))
  - 2.10.38@release-26.05
- `gimp3-with-plugins` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gimp3-with-plugins+in%3Atitle))
  - 3.2.8@master
  - 3.0.8@release-26.05
  - 3.2.8@release-26.11

## Affected package maintainers

@jtojnar, @bddvlpr

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603746

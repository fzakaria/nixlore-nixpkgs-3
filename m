From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sssd: idp provider maps entra id groups by displayname, allowing tenant members to match privileged local groups
Date: Thu, 17 Dec 2026 12:39:56 +0000
Message-ID: <603751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603751
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4075)

## [CVE-2026-146567](https://tracker.security.nixos.org/suggestions/by-id/95915) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146567))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Sssd: idp provider maps entra id groups by displayname, allowing tenant members to match privileged local groups**
A flaw was found in SSSD. This flaw allows privilege escalation to root on host systems configured with the Microsoft Entra ID identity provider. When default short-name group mapping is enabled, SSSD derives local Linux system group names directly from group display names defined in Entra ID. An unprivileged user can create an Entra ID security group with a display name matching privileged local system groups, gaining unauthorized root privileges upon logging in.

### References

- https://github.com/SSSD/sssd/pull/9804
- [RHBZ#2592383](https://bugzilla.redhat.com/show_bug.cgi?id=2592383) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146567 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Patch: https://github.com/SSSD/sssd/commit/2f21b5ea17a0f56b180f15fe2891cc9b21397fc2
```
## Affected packages

- `sssd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sssd+in%3Atitle))
  - 2.13.2@master
  - 2.13.0@release-26.05
  - 2.13.2@release-26.11

## Affected package maintainers

@liberodark, @illustris

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603751

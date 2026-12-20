From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accountsservice: accountsservice: setpassword allows local privilege escalation via newline injection into chpasswd
Date: Sun, 20 Dec 2026 21:48:00 +0000
Message-ID: <605234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605234
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4086)

## [CVE-2026-155683](https://tracker.security.nixos.org/suggestions/by-id/96822) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155683))

**7.3 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Accountsservice: accountsservice: setpassword allows local privilege escalation via newline injection into chpasswd**
A flaw was found in accountsservice. An authenticated local user can exploit this vulnerability by submitting password data containing line break characters to the D-Bus (Desktop Bus) system service. Because the application fails to validate input before passing it to the underlying account management tool, the injected characters allow modifying password records for arbitrary accounts. This enables a local user to bypass authorization checks and escalate privileges to root.

### References

- [RHBZ#2602849](https://bugzilla.redhat.com/show_bug.cgi?id=2602849) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-155683 (`vdb-entry`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/accountsservice/accountsservice/-/work_items/148
- https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/191

## Affected packages

- `accountsservice` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+accountsservice+in%3Atitle))
  - 26.27.3@master
  - 23.13.9@release-26.05
  - 26.27.3@release-26.11

## Affected package maintainers

@pSub, @hesiod, @Hythera, @jtojnar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605234

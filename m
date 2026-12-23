From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modemmanager: modemmanager: at command injection in the mbm plugin
Date: Wed, 23 Dec 2026 14:45:59 +0000
Message-ID: <606471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606471
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4120)

## [CVE-2026-156493](https://tracker.security.nixos.org/suggestions/by-id/98193) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156493))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Modemmanager: modemmanager: at command injection in the mbm plugin**
A flaw was found in ModemManager. Authentication credentials supplied as bearer connection properties through the ModemManager D-Bus interface are not properly escaped before being included in AT commands sent to supported MBM (Ericsson) mobile broadband devices. A local user with an active session on the system could use this to inject arbitrary AT commands on the modem's command channel.

### References

- [RHBZ#2604049](https://bugzilla.redhat.com/show_bug.cgi?id=2604049) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-156493 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `modemmanager` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+modemmanager+in%3Atitle))
  - 1.24.2@master
  - 1.24.2@release-26.05
  - 1.24.2@release-26.11

## Affected package maintainers

@hesiod, @Hythera, @jtojnar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606471

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glib-networking: macOS OpenSSL backend ignores kSecTrustSettingsResultDeny for System keychain root CAs
Date: Sat, 02 Jan 2027 13:48:59 +0000
Message-ID: <610602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610602
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0045)

## [CVE-2026-163044](https://tracker.security.nixos.org/suggestions/by-id/103972) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163044))

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Glib-networking: macOS OpenSSL backend ignores kSecTrustSettingsResultDeny for System keychain root CAs**
A flaw was found in glib-networking. The macOS OpenSSL TLS backend does not retain User or Admin domain kSecTrustSettingsResultDeny decisions when building the OpenSSL trust store, so a System keychain root CA that was explicitly distrusted can still be imported as a TLS trust anchor. An attacker who can present a certificate chain anchored by such a CA may cause applications using this backend to accept a connection that should have been rejected.

### References

- [RHBZ#2609569](https://bugzilla.redhat.com/show_bug.cgi?id=2609569) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-163044 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/245

## Affected packages

- `glib-networking` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glib-networking+in%3Atitle))
  - 2.90.1@master
  - 2.90.1@release-26.11

## Affected package maintainers

@bobby285271, @nekowinston, @theCapypara, @jtojnar, @thunze

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610602

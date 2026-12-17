From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Webkitgtk: cookie policy and samesite bypass via file: documents and blob: popups
Date: Thu, 17 Dec 2026 12:39:48 +0000
Message-ID: <603749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603749
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4073)

## [CVE-2026-154236](https://tracker.security.nixos.org/suggestions/by-id/95753) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154236))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Webkitgtk: cookie policy and samesite bypass via file: documents and blob: popups**
A flaw was found in WebKitGTK. Opening local 'file:' documents or cross-origin 'blob:' popups can cause credentialed cross-site requests to improperly include protected cookies, such as SameSite=Strict, SameSite=Lax and __Host- cookies, and allow third-party cookies to be stored despite blocking policies. Processing maliciously crafted web content may lead to Cross-Site Request Forgery (CSRF) or bypass of third-party cookie restrictions.

### References

- https://bugs.webkit.org/show_bug.cgi?id=323163
- [RHBZ#2600576](https://bugzilla.redhat.com/show_bug.cgi?id=2600576) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154236 (`vdb-entry`, `x_refsource_REDHAT`)

## Affected packages

- `webkitgtk_4_1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+webkitgtk_4_1+in%3Atitle))
  - 2.54.3+abi=4.1@master
  - 2.54.3+abi=4.1@release-26.05
  - 2.54.3+abi=4.1@release-26.11
- `webkitgtk_6_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+webkitgtk_6_0+in%3Atitle))
  - 2.54.3+abi=6.0@master
  - 2.54.3+abi=6.0@release-26.05
  - 2.54.3+abi=6.0@release-26.11

## Affected package maintainers

@nekowinston, @theCapypara, @jtojnar, @bobby285271, @thunze

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603749

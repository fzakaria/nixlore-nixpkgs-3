From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Evolution 3.35.1 through 3.62.2 NULL Pointer Dereference via vCard Save Handler
Date: Sat, 02 Jan 2027 13:54:03 +0000
Message-ID: <610615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610615
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0057)

## [CVE-2026-163878](https://tracker.security.nixos.org/suggestions/by-id/104314) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163878))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**GNOME Evolution 3.35.1 through 3.62.2 NULL Pointer Dereference via vCard Save Handler**
GNOME Evolution from 3.35.1 through 3.62.2 contains a NULL pointer dereference vulnerability in mail_part_vcard_save_clicked_cb() that allows remote attackers to crash the client via a forged button. Attackers can send an HTML email containing a Save To Addressbook class button without a value attribute, crashing Evolution when clicked in preview.

### References

- [VulnCheck Advisory: GNOME Evolution 3.35.1 through 3.62.2 NULL Pointer Dereference via vCard Save Handler](https://www.vulncheck.com/advisories/CVE-2026-163878) (`third-party-advisory`)
- https://gitlab.gnome.org/GNOME/evolution/-/merge_requests/267 (`issue-tracking`)
- https://gitlab.gnome.org/GNOME/evolution/-/blob/3.62.2/src/modules/vcard-inline/e-mail-part-vcard.c#L69-L92 (`technical-description`)

## Affected packages

- `evolution` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+evolution+in%3Atitle))
  - 3.62.2@master
  - 3.62.2@release-26.11

## Affected package maintainers

@bobby285271, @nekowinston, @theCapypara, @jtojnar, @thunze

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610615

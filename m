From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GlitchTip before 7.0.1 Organization Membership Takeover via Reusable Invite Token
Date: Wed, 23 Dec 2026 14:47:24 +0000
Message-ID: <606480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606480
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4129)

## [CVE-2026-156783](https://tracker.security.nixos.org/suggestions/by-id/98422) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156783))

**7.6 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**GlitchTip before 7.0.1 Organization Membership Takeover via Reusable Invite Token**
GlitchTip before 7.0.1 contains an insufficient session expiration vulnerability in invite acceptance that allows authenticated attackers to reuse accepted invite tokens because validate_token checks only HMAC and age. Attackers holding an accepted invite link can send POST requests to the accept endpoint to reassign the membership, including owner roles, to their own account and evict the legitimate member.

### References

- https://gitlab.com/glitchtip/glitchtip-backend/-/releases/v7.0.1 (`release-notes`)
- https://gitlab.com/glitchtip/glitchtip-backend/-/merge_requests/2653 (`issue-tracking`)
- https://gitlab.com/glitchtip/glitchtip-backend/-/commit/95aabc985d4f660565673fede493ef5d42ca7ce6 (`patch`)
- https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v7.0.0/apps/organizations_ext/api.py#L430-475 (`technical-description`)
- https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v7.0.0/apps/organizations_ext/invitation_backend.py#L14-41 (`technical-description`)
- [VulnCheck Advisory: GlitchTip before 7.0.1 Organization Membership Takeover via Reusable Invite Token](https://www.vulncheck.com/advisories/glitchtip-before-7.0.1-organization-membership-takeover-via-reusable-invite-token) (`third-party-advisory`)

## Affected packages

- `glitchtip` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glitchtip+in%3Atitle))
  - 7.0.0@master
  - 6.2.0@release-26.05
  - 7.0.0@release-26.11

## Affected package maintainers

@felbinger

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606480

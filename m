From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty 0.43.1 through 0.51.1 Credential Disclosure via ssh Kitten Askpass
Date: Sat, 02 Jan 2027 13:49:26 +0000
Message-ID: <610607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610607
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0049)

## [CVE-2026-163653](https://tracker.security.nixos.org/suggestions/by-id/104079) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163653))

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Kitty 0.43.1 through 0.51.1 Credential Disclosure via ssh Kitten Askpass**
Kitty 0.43.1 through 0.51.1 contains an insufficiently protected credentials vulnerability in the ssh kitten askpass handler that sends saved destination credentials to jump hosts. Attackers controlling a ProxyJump host can request password authentication to receive the saved password and current TOTP code, then log in to the destination host.

### References

- https://github.com/kovidgoyal/kitty/blob/v0.51.1/kittens/ssh/main.go#L172-L193 (`technical-description`)
- https://github.com/kovidgoyal/kitty/blob/v0.51.1/kittens/ssh/askpass.go#L95-L108 (`technical-description`)
- https://github.com/kovidgoyal/kitty/commit/247ac92e6a76c30a9276dd8af2fcfda6ce0e45a8 (`patch`)
- [VulnCheck Advisory: Kitty 0.43.1 through 0.51.1 Credential Disclosure via ssh Kitten Askpass](https://www.vulncheck.com/advisories/kitty-0.43.1-through-0.51.1-credential-disclosure-via-ssh-kitten-askpass) (`third-party-advisory`)

## Affected packages

- `kitty` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kitty+in%3Atitle))
  - 0.51.1@master
  - 0.51.1@release-26.11
- `kitty-bin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kitty-bin+in%3Atitle))
  - 0.51.1@master
  - 0.49.2@release-26.11

## Affected package maintainers

@rvolosatovs, @Luflosi, @kashw2, @karstx, @leiserfg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610607

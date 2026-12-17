From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: venomous-maker Grav before 1.19.3 SMTP Command Injection via SmtpClient Envelope Addresses
Date: Thu, 17 Dec 2026 12:39:37 +0000
Message-ID: <603747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603747
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4071)

## [CVE-2026-154200](https://tracker.security.nixos.org/suggestions/by-id/95684) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154200))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**venomous-maker Grav before 1.19.3 SMTP Command Injection via SmtpClient Envelope Addresses**
venomous-maker Grav before 1.19.3 contains an SMTP command injection vulnerability in SmtpClient.send() in lib/net/smtp.grav that fails to reject carriage return or line feed characters in envelope addresses. Attackers supplying addresses passed to EmailMessage.from(), to(), cc() or bcc() can inject SMTP commands into MAIL FROM and RCPT TO lines to add recipients or send forged messages.

### References

- https://github.com/venomous-maker/Grav/issues/3 (`issue-tracking`)
- [Grav v1.19.3 Release Notes](https://github.com/venomous-maker/Grav/releases/tag/v1.19.3) (`release-notes`)
- https://github.com/venomous-maker/Grav/blob/v1.19.2/lib/net/smtp.grav#L105-L109 (`technical-description`)
- https://github.com/venomous-maker/Grav/blob/v1.19.2/lib/net/smtp.grav#L244-L250 (`technical-description`)
- https://github.com/venomous-maker/Grav/commit/8407e70f33f560341d72cbbfb17c3095b3917faa (`patch`)
- [VulnCheck Advisory: venomous-maker Grav before 1.19.3 SMTP Command Injection via SmtpClient Envelope Addresses](https://www.vulncheck.com/advisories/venomous-maker-grav-before-1.19.3-smtp-command-injection-via-smtpclient-envelope-addresses) (`third-party-advisory`)

## Affected packages

- `grav` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grav+in%3Atitle))
  - 1.7.53.5@master
  - 1.7.53.5@release-26.05
  - 1.7.53.5@release-26.11

## Affected package maintainers

@rycee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603747

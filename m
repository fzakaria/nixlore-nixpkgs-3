From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq through 2.0.4 CLI OS Command Injection via cli.edn OAuth Endpoint
Date: Thu, 17 Dec 2026 12:37:48 +0000
Message-ID: <603727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603727
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4051)

## [CVE-2026-152869](https://tracker.security.nixos.org/suggestions/by-id/94606) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152869))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Logseq through 2.0.4 CLI OS Command Injection via cli.edn OAuth Endpoint**
Logseq through 2.0.4 contains an OS command injection vulnerability in its CLI on Windows that allows attackers to execute commands by supplying a malicious ./logseq/cli.edn. Attackers can place an oauth-authorize-endpoint or oauth-logout-endpoint value containing a double quote and & in a cloned repository, executing commands via cmd.exe when users run logseq login or logout.

### References

- https://github.com/logseq/logseq/blob/2.0.4/cli/lib/cli_config.ml#L42-L45 (`technical-description`)
- https://github.com/logseq/logseq/blob/2.0.4/cli/lib/auth_state.ml#L296-L305 (`technical-description`)
- https://github.com/logseq/logseq/blob/2.0.4/cli/lib/platform/node/cli_unix.ml#L565-L583 (`technical-description`)
- [VulnCheck Advisory: Logseq through 2.0.4 CLI OS Command Injection via cli.edn OAuth Endpoint](https://www.vulncheck.com/advisories/logseq-through-2.0.4-cli-os-command-injection-via-cli-edn-oauth-endpoint) (`third-party-advisory`)

## Affected packages

- `logseq_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+logseq_2+in%3Atitle))
  - 2.0.2@master
  - 2.0.2@release-26.11

## Affected package maintainers

@TomaSajt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603727

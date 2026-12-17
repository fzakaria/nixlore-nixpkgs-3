From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing strelaypoolsrv through 2.2.0 SSRF via statusAddr Parameter
Date: Thu, 17 Dec 2026 12:37:55 +0000
Message-ID: <603728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603728
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4052)

## [CVE-2026-152883](https://tracker.security.nixos.org/suggestions/by-id/94733) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152883))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**Syncthing strelaypoolsrv through 2.2.0 SSRF via statusAddr Parameter**
Syncthing relay pool server (strelaypoolsrv) through 2.2.0 contains a server-side request forgery vulnerability that allows unauthenticated attackers to make the pool send requests to internal hosts by registering a relay with a crafted statusAddr parameter. Attackers can redirect status polling to arbitrary internal hosts, ports, and paths, disclosing matching JSON response fields through the /endpoint/full API.

### References

- https://github.com/syncthing/syncthing/blob/v2.2.0/cmd/infra/strelaypoolsrv/main.go#L318-L333 (`technical-description`)
- https://github.com/syncthing/syncthing/blob/v2.2.0/cmd/infra/strelaypoolsrv/stats.go#L147-L176 (`technical-description`)
- [VulnCheck Advisory: Syncthing strelaypoolsrv through 2.2.0 SSRF via statusAddr Parameter](https://www.vulncheck.com/advisories/syncthing-strelaypoolsrv-through-2.2.0-ssrf-via-statusaddr-parameter) (`third-party-advisory`)

## Affected packages

- `syncthing` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+syncthing+in%3Atitle))
  - 2.2.0@master
  - 2.1.7@release-26.05
  - 2.2.0@release-26.11

## Affected package maintainers

@ZainKergaye, @Nivalux, @trueNAHO, @jokogr, @peterhoeg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603728

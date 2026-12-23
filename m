From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BerriAI LiteLLM 1.87.0 before 1.108.25 SSRF via /v1beta/agents Routes
Date: Wed, 23 Dec 2026 14:44:06 +0000
Message-ID: <606453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606453
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4105)

## [CVE-2026-156181](https://tracker.security.nixos.org/suggestions/by-id/97704) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156181))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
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

**BerriAI LiteLLM 1.87.0 before 1.108.25 SSRF via /v1beta/agents Routes**
BerriAI LiteLLM 1.87.0 before 1.108.25, 1.109.0 before 1.112.2, and 1.113.0.dev1 before 1.113.0rc2 contains a server-side request forgery vulnerability because the Gemini managed agents /v1beta/agents routes do not restrict caller-supplied request fields such as the provider endpoint. Any API key holder can make the proxy send requests to internal network services and read the responses, exposing internal data and credentials.

### References

- [GitHub Security Advisory (GHSA-mr5r-2ffj-28wp)](https://github.com/BerriAI/litellm/security/advisories/GHSA-mr5r-2ffj-28wp) (`vendor-advisory`)
- [VulnCheck Advisory: BerriAI LiteLLM 1.87.0 before 1.108.25 SSRF via /v1beta/agents Routes](https://www.vulncheck.com/advisories/berriai-litellm-1.87.0-before-1.108.25-ssrf-via-v1beta-agents-routes) (`third-party-advisory`)

## Affected packages

- `litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+litellm+in%3Atitle))
  - 1.113.0@master
  - 1.86.0@release-26.05
  - 1.108.0@release-26.11
- `python313Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.litellm+in%3Atitle))
  - 1.113.0@master
  - 1.86.0@release-26.05
  - 1.108.0@release-26.11
- `python314Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.litellm+in%3Atitle))
  - 1.113.0@master
  - 1.86.0@release-26.05
  - 1.108.0@release-26.11
- `python313Packages.unclecode-litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.unclecode-litellm+in%3Atitle))
  - 1.81.13@master
  - 1.81.13@release-26.11
- `python314Packages.unclecode-litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.unclecode-litellm+in%3Atitle))
  - 1.81.13@master
  - 1.81.13@release-26.11

## Affected package maintainers

@fabaff, @ap-1, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606453

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM 0.34.0 through 0.35.0 ReDoS via sanitize_message Path Redaction
Date: Thu, 17 Dec 2026 12:39:15 +0000
Message-ID: <603743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603743
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4067)

## [CVE-2026-154355](https://tracker.security.nixos.org/suggestions/by-id/95558) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154355))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**vLLM 0.34.0 through 0.35.0 ReDoS via sanitize_message Path Redaction**
vLLM 0.34.0 through 0.35.0 contains an inefficient regular expression vulnerability in sanitize_message() that allows unauthenticated attackers to block API workers by triggering superlinear backtracking. Attackers can send API requests with a long /a/a/a model field string, producing an error message that stalls the worker for seconds to minutes, causing denial of service.

### References

- https://github.com/vllm-project/vllm/pull/60233 (`patch`, `issue-tracking`)
- [GitHub Security Advisory (GHSA-f2g9-pmwr-xwc7)](https://github.com/vllm-project/vllm/security/advisories/GHSA-f2g9-pmwr-xwc7) (`related`, `vendor-advisory`)
- https://github.com/vllm-project/vllm/blob/v0.35.0/vllm/entrypoints/openai/models/serving.py#L55-L62 (`technical-description`)
- [VulnCheck Advisory: vLLM 0.34.0 through 0.35.0 ReDoS via sanitize_message Path Redaction](https://www.vulncheck.com/advisories/vllm-0.34.0-through-0.35.0-redos-via-sanitize-message-path-redaction) (`third-party-advisory`)
- https://github.com/vllm-project/vllm/blob/v0.35.0/vllm/entrypoints/serve/exception_handling/utils.py#L7-L16 (`technical-description`)

## Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle))
  - 0.35.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle))
  - 0.35.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle))
  - 0.35.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `python314Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.vllm+in%3Atitle))
  - 0.35.0@master
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle))
  - 0.35.0@master
  - 0.16.0@release-26.05

## Affected package maintainers

@LunNova, @happysalada, @CertainLach, @daniel-fahey

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603743

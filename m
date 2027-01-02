From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan: security issues =< 3.9.1
Date: Sat, 02 Jan 2027 13:46:45 +0000
Message-ID: <610592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610592
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0035)

## [CVE-2026-163656](https://tracker.security.nixos.org/suggestions/by-id/103751) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163656))

**8.4 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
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

**SiYuan through 3.9.1 Stored XSS via Kernel Notifications**
SiYuan through 3.9.1 contains a stored cross-site scripting vulnerability that allows attackers to inject script by embedding unescaped image addresses or document paths in kernel notifications. Attackers can get users to import a crafted document, executing script in the SiYuan client when users download network images to local assets or roll back history.

### References

- https://github.com/siyuan-note/siyuan/blob/v3.9.1/kernel/model/assets.go#L816 (`technical-description`)
- [GitHub Security Advisory (GHSA-x92g-4j69-jgmv)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-x92g-4j69-jgmv) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/015cf00bade3c9556bbd9f278555f093efed3c08 (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.1/app/src/util/hostCapabilities.ts#L123-L128 (`technical-description`)
- [VulnCheck Advisory: SiYuan through 3.9.1 Stored XSS via Kernel Notifications](https://www.vulncheck.com/advisories/siyuan-through-3.9.1-stored-xss-via-kernel-notifications) (`third-party-advisory`)

## [CVE-2026-163657](https://tracker.security.nixos.org/suggestions/by-id/104255) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163657))

**8.4 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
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

**SiYuan through 3.9.1 Stored XSS via Imported Query Block Attributes**
SiYuan through 3.9.1 contains a stored cross-site scripting vulnerability in importSY0() that preserves data-type, data-content and data-node-id attributes on non-query elements during document import. Attackers can trick users into importing a crafted .sy or Markdown document whose elements blockRender() treats as NodeBlockQueryEmbed queries, executing JavaScript when JavaScript embeds are enabled.

### References

- [GitHub Security Advisory (GHSA-c9wf-6mrm-5j7p)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-c9wf-6mrm-5j7p) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.1/kernel/model/import.go#L630-L635 (`technical-description`)
- https://github.com/siyuan-note/siyuan/commit/31d07f9a7df7f8f715bfa7b700d7ef18b1d580dd (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.1/app/src/protyle/render/blockRender.ts#L25-L37 (`technical-description`)
- [VulnCheck Advisory: SiYuan through 3.9.1 Stored XSS via Imported Query Block Attributes](https://www.vulncheck.com/advisories/siyuan-through-3.9.1-stored-xss-via-imported-query-block-attributes) (`third-party-advisory`)

## [CVE-2026-163516](https://tracker.security.nixos.org/suggestions/by-id/103923) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163516))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**SiYuan through 3.9.1 Information Disclosure via Publish Service Block Responses**
SiYuan through 3.9.1 contains an incorrect authorization vulnerability in the Publish Service that allows publish readers to view individually restricted blocks by querying block order, reference text, and breadcrumb responses. Attackers with access to a published document can call the getDocBlocksOrders handler to retrieve identifiers and text of disabled or password-protected blocks.

### References

- [GitHub Security Advisory (GHSA-r256-43j8-fgjm)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-r256-43j8-fgjm) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.1/kernel/api/block.go#L639-L651 (`technical-description`)
- https://github.com/siyuan-note/siyuan/commit/50a2fbcbd9d391aeca136c88e20ceb186666a8cf (`patch`)
- [VulnCheck Advisory: SiYuan through 3.9.1 Information Disclosure via Publish Service Block Responses](https://www.vulncheck.com/advisories/siyuan-through-3.9.1-information-disclosure-via-publish-service-block-responses) (`third-party-advisory`)

## [CVE-2026-163517](https://tracker.security.nixos.org/suggestions/by-id/104114) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-163517))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**SiYuan through 3.9.1 Information Disclosure via Block Attributes in Publish Service**
SiYuan through 3.9.1 contains an information disclosure vulnerability in the Publish Service that allows publish readers to obtain restricted database identifiers through unfiltered block attributes. The readerBlockIAL() function in kernel/api/contract_search_block.go strips only the memo attribute, leaving attribute view bindings in search, bookmark, and recently updated block results that reveal inaccessible database identifiers but not their contents.

### References

- [GitHub Security Advisory (GHSA-9jfj-427p-pxq7)](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-9jfj-427p-pxq7) (`vendor-advisory`)
- https://github.com/siyuan-note/siyuan/commit/50a2fbcbd9d391aeca136c88e20ceb186666a8cf (`patch`)
- https://github.com/siyuan-note/siyuan/blob/v3.9.1/kernel/api/contract_search_block.go#L58-L69 (`technical-description`)
- [VulnCheck Advisory: SiYuan through 3.9.1 Information Disclosure via Block Attributes in Publish Service](https://www.vulncheck.com/advisories/siyuan-through-3.9.1-information-disclosure-via-block-attributes-in-publish-service) (`third-party-advisory`)

## Affected packages

- `siyuan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+siyuan+in%3Atitle))
  - 3.8.2@master
  - 3.8.2@release-26.11

## Affected package maintainers

@mtul0729, @TomaSajt, @L-Trump

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610592

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.jupyterlab: security issues < 4.6.7
Date: Wed, 23 Dec 2026 14:25:48 +0000
Message-ID: <606434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606434
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4094)

## [CVE-2026-156098](https://tracker.security.nixos.org/suggestions/by-id/97483) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156098))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**JupyterLab from 4.0.0a25 before 4.6.7 XSS via Table of Contents base_numbering**
JupyterLab 4.0.0a25 before 4.6.7 and 4.7.0a0 before 4.7.0b3, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0b3, contain a cross-site scripting vulnerability because table of contents heading numbers, seeded from the notebook's toc.base_numbering metadata, are inserted as HTML. Attackers can share a crafted notebook whose script runs in the JupyterLab origin when opened, without cell execution or notebook trust, and uses the Jupyter Server REST API to read and write files and run code.

### References

- [GitHub Security Advisory (GHSA-54j3-mrh5-8564)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-54j3-mrh5-8564) (`vendor-advisory`)
- [VulnCheck Advisory: JupyterLab from 4.0.0a25 before 4.6.7 XSS via Table of Contents base_numbering](https://www.vulncheck.com/advisories/jupyterlab-from-4.0-0a25-before-4.6.7-xss-via-table-of-contents-base-numbering) (`third-party-advisory`)

## [CVE-2026-156097](https://tracker.security.nixos.org/suggestions/by-id/97606) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156097))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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
- Modified User Interaction (MUI): Passive (P)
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

**JupyterLab 0.35.0 before 4.6.7 HTML Sanitizer CSS Value Bypass via var()**
JupyterLab 0.35.0 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0rc0, have an HTML sanitizer flaw that accepts any inline style CSS value containing an allowed word rather than requiring the whole value to be allowed. Attackers can craft a notebook whose Markdown cell sets position: var(--relative, fixed) to overlay spoofed cells, outputs and prompts across the notebook area and intercept clicks when a victim opens it.

### References

- [GitHub Security Advisory (GHSA-wjrj-337v-c7f7)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-wjrj-337v-c7f7) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/a8a0c40798d25f7aeb1c5e48651f3f9535a7c47a) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/ca437371a0614bd2ee9b541a4f46b2e9dc2e4c9e) (`patch`)
- [VulnCheck Advisory: JupyterLab 0.35.0 before 4.6.7 HTML Sanitizer CSS Value Bypass via var()](https://www.vulncheck.com/advisories/jupyterlab-0.35.0-before-4.6.7-html-sanitizer-css-value-bypass-via-var) (`third-party-advisory`)

## [CVE-2026-156103](https://tracker.security.nixos.org/suggestions/by-id/97633) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156103))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**JupyterLab from 0.24.0 before 4.6.7 XSS via Saved update_display_data Output**
JupyterLab 0.24.0 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0rc0, render saved update_display_data outputs as trusted although Jupyter Server's notebook signer does not check them, causing cross-site scripting. An attacker-supplied notebook becomes signed after any save, including autosave, and its script runs on reopening with the victim's Jupyter Server API access.

### References

- [GitHub Security Advisory (GHSA-2v7v-5fcf-3c6m)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-2v7v-5fcf-3c6m) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/10817440577a633220ca1e5de115816d440a2ddf) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/ee036ca78bf456873fc0bd8b4046150fadaf4d84) (`patch`)
- [VulnCheck Advisory: JupyterLab from 0.24.0 before 4.6.7 XSS via Saved update_display_data Output](https://www.vulncheck.com/advisories/jupyterlab-from-0.24.0-before-4.6.7-xss-via-saved-update-display-data-output) (`third-party-advisory`)

## [CVE-2026-156095](https://tracker.security.nixos.org/suggestions/by-id/97646) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156095))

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

**JupyterLab 0.35.0 before 4.6.7 ReDoS via HTML Sanitizer CSS Style Validation**
JupyterLab from 0.35.0 before 4.6.7 contains a regular expression denial of service vulnerability in its HTML sanitizer that allows file authors to freeze the page through crafted CSS style values. Attackers can place repeated words in properties like font-family within Markdown cells to block the browser main thread, refreezing on each workspace reload.

### References

- [GitHub Security Advisory (GHSA-629w-8cx8-mwcf)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-629w-8cx8-mwcf) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/a8a0c40798d25f7aeb1c5e48651f3f9535a7c47a) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/ca437371a0614bd2ee9b541a4f46b2e9dc2e4c9e) (`patch`)
- [VulnCheck Advisory: JupyterLab 0.35.0 before 4.6.7 ReDoS via HTML Sanitizer CSS Style Validation](https://www.vulncheck.com/advisories/jupyterlab-0.35.0-before-4.6.7-redos-via-html-sanitizer-css-style-validation) (`third-party-advisory`)

## [CVE-2026-156106](https://tracker.security.nixos.org/suggestions/by-id/97671) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156106))

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**JupyterLab before 4.6.7 XSS via Show All Kernel Activity Console Option**
JupyterLab before 4.6.7 and Notebook 7 before 7.6.6 let users turn on a console's "Show All Kernel Activity" option without warning that output from code other kernel clients run is rendered as trusted. A user who can run code on the shared kernel can emit HTML containing a script that runs in the victim's page and uses the Jupyter server REST API with the victim's rights to read and change files.

### References

- [GitHub Security Advisory (GHSA-q69v-j5mh-8mqg)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-q69v-j5mh-8mqg) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/285087bb6852b06c0ce087e6d1a49e8a805aacaa) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/d2cf8dd753af4521a863c3725d0a95b7e520e358) (`patch`)
- [VulnCheck Advisory: JupyterLab before 4.6.7 XSS via Show All Kernel Activity Console Option](https://www.vulncheck.com/advisories/jupyterlab-before-4.6.7-xss-via-show-all-kernel-activity-console-option) (`third-party-advisory`)

## [CVE-2026-156099](https://tracker.security.nixos.org/suggestions/by-id/97692) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156099))

**7.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab from 4.0.0a29 before 4.6.7 Dependency Confusion via Extension Manager**
JupyterLab 4.0.0a29 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0b3, contain a dependency confusion flaw in the PyPI Extension Manager, which looks up updates under names derived from npm extension names rather than the installed Python package. Attackers can register such an unclaimed PyPI name with a higher version so that clicking "Update to" installs their package and runs code as the Jupyter server user.

### References

- [GitHub Security Advisory (GHSA-7mxp-rxgc-hxp8)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-7mxp-rxgc-hxp8) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/a095e06b142c85b08b4c4fc0bf56c0cd3c1c2ba2) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/c9a8407937ae8e04ba8d3fe346aaa7b03afbc447) (`patch`)
- [VulnCheck Advisory: JupyterLab from 4.0.0a29 before 4.6.7 Dependency Confusion via Extension Manager](https://www.vulncheck.com/advisories/jupyterlab-from-4.0-0a29-before-4.6.7-dependency-confusion-via-extension-manager) (`third-party-advisory`)

## [CVE-2026-156094](https://tracker.security.nixos.org/suggestions/by-id/97717) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156094))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 3.0.0 before 4.6.7 XSS via Settings Prefix or Translations**
JupyterLab 3.0.0 before 4.6.7 and 4.7.0 pre-releases before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6, contain a cross-site scripting vulnerability because the placeholder text of the Contextual Help panel and the JSON Settings Editor error pane is built as HTML from unescaped translated strings. An attacker who gets a user to import a crafted settings file with a malicious stringsPrefix, or who alters a language pack's translations, can run script in the user's session to read and write files, run kernel code, and open terminals.

### References

- [GitHub Security Advisory (GHSA-w3jj-j4c7-fxhj)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-w3jj-j4c7-fxhj) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/8f43a953bdce112211d42ee81f99d412ba3d9922) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/dd1dff377885381b3a0e8c3b5489cc86c0ff9385) (`patch`)
- [VulnCheck Advisory: JupyterLab 3.0.0 before 4.6.7 XSS via Settings Prefix or Translations](https://www.vulncheck.com/advisories/jupyterlab-3.0.0-before-4.6.7-xss-via-settings-prefix-or-translations) (`third-party-advisory`)

## [CVE-2026-156100](https://tracker.security.nixos.org/suggestions/by-id/97500) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156100))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 4.4.0 before 4.6.7 Settings Import Hides Code-Running Key Bindings**
The Settings Editor import in JupyterLab 4.4.0 before 4.6.7 and 4.7.0 pre-releases before 4.7.0rc0, and in Notebook 7.4.0 before 7.6.6, lists only section names, pre-ticks every section, and imports unticked sections anyway. A crafted settings file that a user imports can bind ordinary keys to commands that run code in a server kernel as that user, or disable HTML trust and sanitizer protections so that attacker files run script in the JupyterLab origin.

### References

- [GitHub Security Advisory (GHSA-7f3q-4xm7-hwc8)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-7f3q-4xm7-hwc8) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/217e5b5f61497de9585a9a4937cb0a8906bdb58f) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/696ff794e54bb31cb9d97747c36883a77aae9494) (`patch`)
- [VulnCheck Advisory: JupyterLab 4.4.0 before 4.6.7 Settings Import Hides Code-Running Key Bindings](https://www.vulncheck.com/advisories/jupyterlab-4.4.0-before-4.6.7-settings-import-hides-code-running-key-bindings) (`third-party-advisory`)

## [CVE-2026-156105](https://tracker.security.nixos.org/suggestions/by-id/97522) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156105))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 4.5.7 before 4.6.7 Command Execution via Markdown Preview Trust Persistence**
JupyterLab 4.5.7 before 4.6.7 and 4.7.0 pre-releases before 4.7.0rc0, including Notebook 7.5.6 before 7.6.6, do not withdraw Markdown preview trust granted via the "Run Command?" prompt when the preview renders new content. A user with write access to a shared Markdown file can replace it so that, after the victim reloads the trusted preview, one button click runs an attacker-chosen command, such as executing kernel code with the victim's privileges.

### References

- [GitHub Security Advisory (GHSA-3hvx-gjq6-v8qw)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-3hvx-gjq6-v8qw) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/23f12acededb5b2281bb564090b655bcac96d173) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/e5b0f15c3fb05303673b80936d2ccfc2cd8c58a8) (`patch`)
- [VulnCheck Advisory: JupyterLab 4.5.7 before 4.6.7 Command Execution via Markdown Preview Trust Persistence](https://www.vulncheck.com/advisories/jupyterlab-4.5.7-before-4.6.7-command-execution-via-markdown-preview-trust-persistence) (`third-party-advisory`)

## [CVE-2026-156101](https://tracker.security.nixos.org/suggestions/by-id/97548) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156101))

**8.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 4.5.7 before 4.6.7 Command Link Prompt Bypass in Notebooks**
JupyterLab 4.5.7 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, as bundled in Notebook 7, skips the "Run Command?" prompt for Markdown-cell command links once all code cells are trusted, which saving, clearing outputs, or adding a cell achieves without user trust. Attackers can share notebooks whose disguised button runs arbitrary commands, such as executing cells in the user's kernel, on one click.

### References

- [GitHub Security Advisory (GHSA-5ww6-jv8j-qg83)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-5ww6-jv8j-qg83) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/23f12acededb5b2281bb564090b655bcac96d173) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/e5b0f15c3fb05303673b80936d2ccfc2cd8c58a8) (`patch`)
- [VulnCheck Advisory: JupyterLab 4.5.7 before 4.6.7 Command Link Prompt Bypass in Notebooks](https://www.vulncheck.com/advisories/jupyterlab-4.5.7-before-4.6.7-command-link-prompt-bypass-in-notebooks) (`third-party-advisory`)

## [CVE-2026-156093](https://tracker.security.nixos.org/suggestions/by-id/97570) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156093))

**7.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 3.0.0 before 4.6.7 Path Traversal in HTML Viewer Base URL**
JupyterLab 3.0.0 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0rc0, contain a path traversal in the HTML viewer, which does not URL-escape file paths, so a crafted file name points the XSRF-token-bearing base URL at other server endpoints. Attackers who plant files in a folder the user opens can make a link click in a ping-sending browser mark their notebook as trusted, running script with the user's Jupyter Server API access once opened.

### References

- [GitHub Security Advisory (GHSA-f74x-hgwm-2849)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-f74x-hgwm-2849) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/31c63f97342b0ff7a9dafc899d9f1acc3443abfb) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/8413ad7558acfe225d1ccbc4aeb8e6bdea0b8db3) (`patch`)
- [VulnCheck Advisory: JupyterLab 3.0.0 before 4.6.7 Path Traversal in HTML Viewer Base URL](https://www.vulncheck.com/advisories/jupyterlab-3.0.0-before-4.6.7-path-traversal-in-html-viewer-base-url) (`third-party-advisory`)

## [CVE-2026-156107](https://tracker.security.nixos.org/suggestions/by-id/97583) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156107))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab 4.5.0 before 4.6.7 XSS via HTML Viewer Trust Reload**
JupyterLab 4.5.0 before 4.6.7 and 4.7.0 pre-releases before 4.7.0rc0, also bundled in Notebook 7.5.0 before 7.6.6, contain a cross-site scripting vulnerability in the @jupyterlab/htmlviewer HTML viewer, which binds Trust HTML to the open tab rather than the trusted content. A user with write access to a shared HTML file can replace a file another user trusted, so that reloading the viewer runs their scripts in the victim's JupyterLab origin and uses the Jupyter Server REST API to access files and start kernels or terminals.

### References

- [GitHub Security Advisory (GHSA-mrp8-89fh-4g5j)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-mrp8-89fh-4g5j) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/23f12acededb5b2281bb564090b655bcac96d173) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/e5b0f15c3fb05303673b80936d2ccfc2cd8c58a8) (`patch`)
- [VulnCheck Advisory: JupyterLab 4.5.0 before 4.6.7 XSS via HTML Viewer Trust Reload](https://www.vulncheck.com/advisories/jupyterlab-4.5.0-before-4.6.7-xss-via-html-viewer-trust-reload) (`third-party-advisory`)

## [CVE-2026-156104](https://tracker.security.nixos.org/suggestions/by-id/97492) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156104))

**7.4 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**JupyterLab before 4.6.7 Path Traversal XSS via Contents Requests**
JupyterLab from 0.19.0 before 4.6.7 and Jupyter Notebook from 7.0.0 before 7.6.6 contain a path traversal vulnerability in contents requests that lets a document path escape the contents API into the raw file handler, bypassing notebook trust. Attackers who plant a crafted notebook under the server root and lure a logged-in user to a link naming it can run scripts that read and write files and start kernels and terminals as the user.

### References

- [GitHub Security Advisory (GHSA-qm7h-2957-7cc3)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-qm7h-2957-7cc3) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/5103c0783fe7daac39ed509b9c053b88e02b891c) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/925d134c259d076dd73d4c28adc42b41cb816fc8) (`patch`)
- [VulnCheck Advisory: JupyterLab before 4.6.7 Path Traversal XSS via Contents Requests](https://www.vulncheck.com/advisories/jupyterlab-before-4.6.7-path-traversal-xss-via-contents-requests) (`third-party-advisory`)

## [CVE-2026-156102](https://tracker.security.nixos.org/suggestions/by-id/97508) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156102))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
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
- Modified Attack Vector (MAV): Network (N)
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

**JupyterLab 0.25.0 before 4.6.7 XSS via Vega Chart Renderer**
JupyterLab 0.25.0 before 4.6.7 and 4.7.0a0 before 4.7.0rc0, and Jupyter Notebook 7.0.0 before 7.6.6 and 7.7.0a0 before 7.7.0rc0, contain a cross-site scripting vulnerability because the Vega renderer is registered as safe for untrusted content and never checks whether outputs are trusted. An attacker can supply a notebook or Vega/Vega-Lite file whose chart specification runs JavaScript in the JupyterLab origin when opened, enabling use of the Jupyter Server API to read and write files, start kernels or terminals, or exfiltrate the server token.

### References

- [GitHub Security Advisory (GHSA-x6gv-jwhv-j8w6)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-x6gv-jwhv-j8w6) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/53959b6277c6891ff15a045a7979897e81ce6d4e) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/70700badb63839d7bac5bb0c8e0747b4caec77fd) (`patch`)
- [VulnCheck Advisory: JupyterLab 0.25.0 before 4.6.7 XSS via Vega Chart Renderer](https://www.vulncheck.com/advisories/jupyterlab-0.25.0-before-4.6.7-xss-via-vega-chart-renderer) (`third-party-advisory`)

## [CVE-2026-156096](https://tracker.security.nixos.org/suggestions/by-id/97513) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156096))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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
- Modified User Interaction (MUI): Passive (P)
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

**JupyterLab 4.0.0 before 4.6.7 UI Redressing via Sanitizer-Retained Class Names**
JupyterLab from 4.0.0 before 4.6.7 contains a UI redressing vulnerability because its HTML sanitizer keeps JupyterLab and Lumino class attributes in Markdown and untrusted HTML outputs. Attackers can craft notebooks using classes like jp-HoverBox and lm-DockPanel-overlay to draw click-through overlays imitating cells and dialogs, redirecting user clicks to underlying cells.

### References

- [GitHub Security Advisory (GHSA-mv93-4788-vq8f)](https://github.com/jupyterlab/jupyterlab/security/advisories/GHSA-mv93-4788-vq8f) (`vendor-advisory`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/ee6d0ea8d6a100ee5d203db7756d27f5086fde0d) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/f67cf2116735993afcaacb0d267acd54e18428c8) (`patch`)
- [Patch Commit](https://github.com/jupyterlab/jupyterlab/commit/f7ce660196f7e81be51c273094109690cbdb3f9a) (`patch`)
- [VulnCheck Advisory: JupyterLab 4.0.0 before 4.6.7 UI Redressing via Sanitizer-Retained Class Names](https://www.vulncheck.com/advisories/jupyterlab-4.0.0-before-4.6.7-ui-redressing-via-sanitizer-retained-class-names) (`third-party-advisory`)

## Affected packages

- `python313Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.jupyterlab+in%3Atitle))
  - 4.6.4@master
  - 4.5.7@release-26.05
  - 4.6.4@release-26.11
- `python314Packages.jupyterlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.jupyterlab+in%3Atitle))
  - 4.6.4@master
  - 4.5.7@release-26.05
  - 4.6.4@release-26.11

## Affected package maintainers

@GaetanLepage, @thomasjm, @haansn08, @natsukium

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606434

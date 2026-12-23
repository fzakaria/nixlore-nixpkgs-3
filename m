From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proftpd: security issues < 1.3.9g
Date: Wed, 23 Dec 2026 14:14:20 +0000
Message-ID: <606427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606427
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4092)

## [CVE-2026-156314](https://tracker.security.nixos.org/suggestions/by-id/97785) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156314))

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

**ProFTPD before 1.3.9g and 1.3.10rc7 mod_sftp NULL Pointer Dereference via KEX_DH_GEX_REQUEST**
ProFTPD before 1.3.9g and 1.3.10rc1 before 1.3.10rc7 contains a NULL pointer dereference vulnerability in mod_sftp key exchange that allows unauthenticated remote attackers to crash the SFTP session process. Attackers can negotiate curve25519-sha256 via KEXINIT then send an unexpected KEX_DH_GEX_REQUEST, causing sftp_kex_handle() to pass a NULL DH object to DH_set0_pqg() and segfault.

### References

- https://github.com/proftpd/proftpd/pull/2575 (`patch`, `issue-tracking`)
- [ProFTPD v1.3.9g Release Notes](https://github.com/proftpd/proftpd/releases/tag/v1.3.9g) (`release-notes`)
- [ProFTPD v1.3.10rc7 Release Notes](https://github.com/proftpd/proftpd/releases/tag/v1.3.10rc7) (`release-notes`)
- https://github.com/proftpd/proftpd/commit/8e445198af363969cae79f976116884fa5fee723 (`patch`)
- https://github.com/proftpd/proftpd/commit/aad4b39a54bc731eadef2038786d3185aaa503c4 (`patch`)
- https://github.com/proftpd/proftpd/blob/v1.3.10rc6/contrib/mod_sftp/kex.c#L3456-L3458 (`technical-description`)
- https://github.com/proftpd/proftpd/blob/v1.3.10rc6/contrib/mod_sftp/kex.c#L6363-L6364 (`technical-description`)
- [VulnCheck Advisory: ProFTPD before 1.3.9g and 1.3.10rc7 mod_sftp NULL Pointer Dereference via KEX_DH_GEX_REQUEST](https://www.vulncheck.com/advisories/proftpd-before-1.3-9g-and-1.3-10rc7-mod-sftp-null-pointer-dereference-via-kex-dh-gex-request) (`third-party-advisory`)

## [CVE-2026-156312](https://tracker.security.nixos.org/suggestions/by-id/97949) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156312))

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

**ProFTPD before 1.3.9g and 1.3.10rc7 mod_sftp NULL Pointer Dereference via Publickey Algorithm**
ProFTPD before 1.3.9g and 1.3.10rc1 before 1.3.10rc7 contains a NULL pointer dereference in mod_sftp publickey authentication that allows unauthenticated remote attackers to crash the SFTP session process. Attackers can send an SSH_MSG_USERAUTH_REQUEST stating an RSA, DSA or ECDSA algorithm with an ssh-ed25519 key blob, causing sftp_keys_verify_pubkey_type() to dereference a NULL key and segfault.

### References

- https://github.com/proftpd/proftpd/pull/2571 (`patch`, `issue-tracking`)
- [ProFTPD v1.3.9g Release Notes](https://github.com/proftpd/proftpd/releases/tag/v1.3.9g) (`release-notes`)
- [ProFTPD v1.3.10rc7 Release Notes](https://github.com/proftpd/proftpd/releases/tag/v1.3.10rc7) (`release-notes`)
- https://github.com/proftpd/proftpd/commit/247eb3b611edf8959e055c537d391324a4e95791 (`patch`)
- https://github.com/proftpd/proftpd/commit/6ab6b0436fdde9818a3bcb876f2b38fa3a0a9462 (`patch`)
- https://github.com/proftpd/proftpd/blob/v1.3.9f/contrib/mod_sftp/keys.c#L5181-L5215 (`technical-description`)
- https://github.com/proftpd/proftpd/blob/v1.3.10rc6/contrib/mod_sftp/keys.c#L6581-L6622 (`technical-description`)
- [VulnCheck Advisory: ProFTPD before 1.3.9g and 1.3.10rc7 mod_sftp NULL Pointer Dereference via Publickey Algorithm](https://www.vulncheck.com/advisories/proftpd-before-1.3-9g-and-1.3-10rc7-mod-sftp-null-pointer-dereference-via-publickey-algorithm) (`third-party-advisory`)

## Affected packages

- `proftpd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+proftpd+in%3Atitle))
  - 1.3.9f@master
  - 1.3.9e@release-26.05
  - 1.3.9f@release-26.11

## Affected package maintainers

@osnyx, @leona-ya

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606427

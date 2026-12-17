From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5: security issues < 1.22.3
Date: Thu, 17 Dec 2026 11:37:54 +0000
Message-ID: <603645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603645
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3986)

## [CVE-2026-71199](https://tracker.security.nixos.org/suggestions/by-id/93780) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-71199))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**MIT krb5 (aka Kerberos 5) 1.14 through 1.22.x before 1.22.3 …**
MIT krb5 (aka Kerberos 5) 1.14 through 1.22.x before 1.22.3 is vulnerable to an authentication indicator bypass due to insufficient verification of CAMMAC checksums. A checksum could be unkeyed.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)
- https://github.com/krb5/krb5/commit/d97f92d1afd8c44b84c43ef16eb3eb1d7ed879b4 (`patch`)

## [CVE-2026-118380](https://tracker.security.nixos.org/suggestions/by-id/94205) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118380))

**4.7 MEDIUM** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**In MIT krb5 (aka Kerberos 5) 1.4 through 1.22.x before …**
In MIT krb5 (aka Kerberos 5) 1.4 through 1.22.x before 1.22.3, an active network attacker can alter the arguments sent by a legitimate client to RPC services protected by RPCSEC_GSS, or cause return values to be sent in plain text. libgssrpc did not use the verified service type included in the RPC request to determine how to unwrap arguments and wrap return values, and instead used the unverified service type included during authentication.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)

## [CVE-2026-111423](https://tracker.security.nixos.org/suggestions/by-id/94366) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111423))

**8.2 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**CISA ADP Vulnrichment**
MIT krb5 (aka Kerberos 5) 1.21 through 1.22.x before 1.22.3 can improperly treat PACs as verified due to a logic error when validating their cryptographic checksums.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)

## [CVE-2026-107884](https://tracker.security.nixos.org/suggestions/by-id/93902) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107884))

**4.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**CISA ADP Vulnrichment**
In MIT krb5 (aka Kerberos 5) 1.15 through 1.22.x before 1.22.3, a client with administrative privileges in kadmin can bypass the lockdown_keys attribute using the password change protocol.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)

## [CVE-2026-71200](https://tracker.security.nixos.org/suggestions/by-id/94215) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-71200))

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**CISA ADP Vulnrichment**
MIT krb5 (aka Kerberos 5) 1.10 through 1.22.x before 1.22.3 is vulnerable to a KDC denial of service attack (via NULL pointer dereference) if the KDC is configured to support PKINIT.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)

## [CVE-2026-107364](https://tracker.security.nixos.org/suggestions/by-id/94397) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107364))

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**In MIT krb5 (aka Kerberos 5) before 1.22.3, an unauthenticated …**
In MIT krb5 (aka Kerberos 5) before 1.22.3, an unauthenticated attacker can cause a KDC crash via an out-of-bounds memory read.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)
- https://web.mit.edu/kerberos/advisories/MITKRB5-SA-2026-001.txt (`vendor-advisory`)

## Affected packages

- `krb5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+krb5+in%3Atitle))
  - 1.22.3@master
  - 1.22.2@release-26.05
  - 1.22.3@release-26.11
- `libkrb5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libkrb5+in%3Atitle))
  - 1.22.3@master
  - 1.22.2@release-26.05
  - 1.22.3@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603645

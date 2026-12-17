From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krb5: security issues < 1.22.4
Date: Thu, 17 Dec 2026 11:38:25 +0000
Message-ID: <603646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603646
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3987)

## [CVE-2026-131918](https://tracker.security.nixos.org/suggestions/by-id/94872) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-131918))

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

**In MIT krb5 (aka Kerberos 5) before 1.22.4, the KDC …**
In MIT krb5 (aka Kerberos 5) before 1.22.4, the KDC skips the TGS authenticator checksum validation if the request cannot be decoded by the KDC's simple ASN.1 DER decoder. Using this flaw, an attacker who records a TGS request can cause the KDC to issue tickets with parameters of the attacker's choosing for the next few minutes. The attacker will not obtain the issued tickets' session keys, and thus cannot authenticate to application servers using them. An attacker could use this vulnerability to falsify messages in the KDC log. An attacker with privileges under the traditional S4U2Proxy authorization model, but not the ok-to-auth-as-delegate privilege, could use this attack to create false evidence tickets.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-138338](https://tracker.security.nixos.org/suggestions/by-id/94094) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-138338))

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

**CISA ADP Vulnrichment**
In MIT krb5 (aka Kerberos 5) 1.8 through 1.22.x before 1.22.4, an attacker can circumvent the account lockout system by sending multiple pa-data elements in an AS-REQ.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-131917](https://tracker.security.nixos.org/suggestions/by-id/94401) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-131917))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CISA ADP Vulnrichment**
MIT krb5 (aka Kerberos 5) before 1.22.4 is vulnerable to a ping-pong denial of service attack against kadmind via the password-change service.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-144716](https://tracker.security.nixos.org/suggestions/by-id/93974) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144716))

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**In MIT krb5 (aka Kerberos 5) 1.7 through 1.22.x before …**
In MIT krb5 (aka Kerberos 5) 1.7 through 1.22.x before 1.22.4, an attacker in possession of a two-component principal whose first component is a left substring of "kiprop" can authenticate to kadmind's iprop service as any client principal and obtain access to Kerberos database contents, including key data encrypted in the database master key.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-137717](https://tracker.security.nixos.org/suggestions/by-id/94259) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137717))

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**CISA ADP Vulnrichment**
In MIT krb5 (aka Kerberos 5) 1.10 through 1.22.x before 1.22.4, an unauthenticated attacker can crash the KDC by exhausting its stack, by using many padata elements in an AS-REQ.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-144713](https://tracker.security.nixos.org/suggestions/by-id/94362) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144713))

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

**In MIT krb5 (aka Kerberos 5) 1.8 through 1.22.x before …**
In MIT krb5 (aka Kerberos 5) 1.8 through 1.22.x before 1.22.4, an attacker with control of a Kerberos realm connected to the local realm can issue tickets whose clients improperly match rule-based auth_to_local configuration directives intended to match principals in other realms.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

## [CVE-2026-144714](https://tracker.security.nixos.org/suggestions/by-id/94818) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144714))

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**In MIT krb5 (aka Kerberos 5) before 1.22.4, an authenticated …**
In MIT krb5 (aka Kerberos 5) before 1.22.4, an authenticated attacker can exhaust the memory resources of a KDC via a single request, due to quadratic memory consumption in the process of looking for an alternate cross-realm TGS principal.

### References

- https://web.mit.edu/kerberos/krb5-1.22/ (`release-notes`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603646

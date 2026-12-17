From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgbouncer: security issues < 1.26.2
Date: Thu, 17 Dec 2026 10:03:45 +0000
Message-ID: <603617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603617
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3982)

## [CVE-2026-145681](https://tracker.security.nixos.org/suggestions/by-id/95526) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145681))

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**PgBouncer double free on out-of-memory while handling Parse message**
In PgBouncer 1.21.0 through 1.26.1, with prepared statement support enabled, an out-of-memory error while handling a Parse message can cause prepared statement data to be freed twice, and a server connection whose prepared statement state no longer matches to be returned to the pool.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145686](https://tracker.security.nixos.org/suggestions/by-id/95102) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145686))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**PgBouncer denial of service via over-long clear-text password**
An unauthenticated remote attacker can make PgBouncer before 1.26.2 unresponsive for all clients, or crash it, by sending an over-long clear-text password. This affects clear-text password authentication for users whose stored password is a SCRAM secret. The crash also requires max_packet_size to be raised above its default.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145679](https://tracker.security.nixos.org/suggestions/by-id/95130) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145679))

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**PgBouncer authentication bypass for replication connections with LDAP HBA rules**
In PgBouncer 1.25.0 through 1.26.1, with auth_type = hba and an HBA file containing ldap rules for non-replication connections, the wrong HBA rule is checked for replication connections. An unauthenticated remote attacker can use this to log in as any user that has no entry in auth_file.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145687](https://tracker.security.nixos.org/suggestions/by-id/95361) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145687))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**PgBouncer use-after-free when logging too-long user name**
With log_connections enabled (the default), an unauthenticated remote attacker can make PgBouncer 1.23.0 through 1.26.1 read freed memory, and possibly crash, by sending a large StartupMessage with a too-long user name.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145678](https://tracker.security.nixos.org/suggestions/by-id/95671) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145678))

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**PgBouncer accepts "md5" as password when auth_query returns NULL password**
In PgBouncer 1.6.0 through 1.26.1, when auth_query returns a NULL password for a user, the string "md5" is stored as that user's password and accepted as valid. With the default auth_query, this applies to roles whose password has expired; with any auth_query, to roles without a password. An unauthenticated remote attacker who knows the name of such a role can log in as that role. This defeats the fix for CVE-2025-2291.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145684](https://tracker.security.nixos.org/suggestions/by-id/95816) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145684))

**8.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**PgBouncer use-after-free when killing a database**
When a database is killed, using KILL or by removing it from the configuration and reloading, PgBouncer before 1.26.2 can leave a waiting client pointing to the freed pool. This leads to a use-after-free and a possible crash.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145683](https://tracker.security.nixos.org/suggestions/by-id/95565) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145683))

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**PgBouncer releases server connection mid-packet, allowing SQL execution as another user**
In transaction and statement pooling mode, PgBouncer before 1.26.2 can release a server connection back to the pool while its client is still forwarding a packet to it. The rest of that packet is then sent to whichever server connection next reuses the same slot, including one in another pool authenticated as a different user. An authenticated client can use this to execute SQL as another user, in another database.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145680](https://tracker.security.nixos.org/suggestions/by-id/95800) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145680))

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**PgBouncer SCRAM authentication accepts empty password**
PgBouncer before 1.26.2 accepts a SCRAM login with an empty password for users whose stored password is empty. This includes users listed in auth_file without a password, users removed from auth_file followed by a reload, and, when auth_user is set, password-less entries such as the built-in pgbouncer user for which auth_query returns no row. An unauthenticated remote attacker can log in as such a user.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145685](https://tracker.security.nixos.org/suggestions/by-id/95815) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145685))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**PgBouncer stack buffer overflow in SCRAM client-final-message**
The fix for CVE-2026-6665 in PgBouncer 1.25.2 was incomplete. A malicious PostgreSQL server that sends a SCRAM server-first-message with a long nonce can still cause a stack buffer overflow of up to 45 bytes in PgBouncer 1.25.2 through 1.26.1.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## [CVE-2026-145682](https://tracker.security.nixos.org/suggestions/by-id/95850) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145682))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**PgBouncer client queries can run as auth_user**
When auth_query is used, PgBouncer before 1.26.2 resumes a client's login before unlinking it from the auth_user server connection that ran the query. A client that has already sent the rest of its login can finish logging in while still holding that connection, and its queries then run with the privileges of auth_user. This affects plain, trust, cert, and peer authentication.

### References

- https://www.pgbouncer.org/changelog.html#pgbouncer-126x

## Affected packages

- `pgbouncer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pgbouncer+in%3Atitle))
  - 1.26.1@master
  - 1.26.1@release-26.05
  - 1.26.1@release-26.11

## Affected package maintainers

@1000101

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603617

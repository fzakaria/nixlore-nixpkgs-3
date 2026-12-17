From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: valkey: security issues < 9.2.2, < 9.1.5
Date: Thu, 17 Dec 2026 11:57:57 +0000
Message-ID: <603654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603654
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3988)

## [CVE-2026-125946](https://tracker.security.nixos.org/suggestions/by-id/93194) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125946))

**7.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Valkey: Integer overflow in the HSETEX field count leaks memory and corrupts the propagation vector**
In Valkey 9.0.x from 9.0.2 before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, hsetexCommand() does not reject a negative field count, and a count that wraps to zero makes HSETEX run with no field-value pairs. An authenticated user who can run HSETEX can then make the server permanently lose memory that neither eviction nor FLUSHALL recovers, and grow memory use past maxmemory. The same command reads one slot past its argument array and can write one pointer past the propagation vector, which has been used to crash the server at a chosen address and, with a known heap address, to read server memory.

### References

- https://github.com/valkey-io/valkey/pull/5821
- https://github.com/valkey-io/valkey/security/advisories/GHSA-5743-mfmx-4p8g

## [CVE-2026-125947](https://tracker.security.nixos.org/suggestions/by-id/93500) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125947))

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Valkey: Use-after-free of the running Lua state when a function calls CLUSTER REPLICATE NO ONE**
In Valkey 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, CLUSTER REPLICATE lacks the NOSCRIPT flag, so a script or function can call it. On a cluster replica, CLUSTER REPLICATE NO ONE resets the function engine and closes the Lua state that the calling function is still running in. A user with @admin privileges who can run FCALL can use this to keep executing on freed memory and run arbitrary commands as the user the server runs as, which crosses the boundary that enable-module-command, enable-debug-command and enable-protected-configs keep between an administrator of the data store and the host. Standalone servers are not affected.

### References

- https://github.com/valkey-io/valkey/pull/5824
- https://github.com/valkey-io/valkey/security/advisories/GHSA-3cf8-frp8-89wv

## [CVE-2026-125943](https://tracker.security.nixos.org/suggestions/by-id/93528) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125943))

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

**Valkey: Heap buffer overflow in the script debugger's print command after failed eval**
In Valkey 9.1.x before 9.1.5 and 9.2.x before 9.2.2, the Lua script debugger's eval command leaves an error message on the Lua stack each time its argument fails to compile, and the print command then pushes values for nested tables without checking the remaining stack space. An authenticated user who can run EVAL and SCRIPT DEBUG can write 32 bytes past the end of the Lua stack's heap block, eight of them chosen by the user, which corrupts an adjacent Lua object and crashes the server at an address the user supplies. Only SCRIPT DEBUG SYNC reaches the server process; in YES mode the forked child is affected.

### References

- https://github.com/valkey-io/valkey/pull/5825
- https://github.com/valkey-io/valkey/security/advisories/GHSA-wf58-8gqv-r8gc

## [CVE-2026-125944](https://tracker.security.nixos.org/suggestions/by-id/93555) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125944))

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

**Valkey: Sentinel hello message discloses the primary's password and redirects monitoring to an attacker address**
In Valkey before 7.2.17, 8.0.x before 8.0.14, 8.1.x before 8.1.13, 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, Sentinel trusts the configuration epoch carried in hello messages on the __sentinel__:hello channel. A user on a monitored primary or replica whose ACL allows only PUBLISH to that channel can publish a hello message with a higher epoch and an attacker-chosen primary address. Every Sentinel watching the instance then switches to that address, persists the change, and sends the configured primary password (auth-pass) to it in plaintext.

### References

- https://github.com/valkey-io/valkey/pull/5826
- https://github.com/valkey-io/valkey/security/advisories/GHSA-qmf5-f772-56r5

## [CVE-2026-125945](https://tracker.security.nixos.org/suggestions/by-id/93591) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125945))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Valkey: Sentinel configuration injection through a newline in the hello hostname**
In Valkey before 7.2.17, 8.0.x before 8.0.14, 8.1.x before 8.1.13, 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, when Sentinel runs with both sentinel resolve-hostnames yes and sentinel announce-hostnames yes (both default to no), it keeps an unresolvable address from a hello message verbatim and writes it unquoted into sentinel.conf. A user who can PUBLISH to __sentinel__:hello on a monitored primary or replica can include spaces and newlines in the address and write arbitrary directives into the configuration of every Sentinel watching that instance, such as client-reconfig-script, dir, logfile and ACL user entries. The injected directives take effect at the next Sentinel restart and can lead to execution of a command as the Sentinel's operating system user.

### References

- https://github.com/valkey-io/valkey/pull/5827
- https://github.com/valkey-io/valkey/security/advisories/GHSA-3w5p-w7w2-4553

## [CVE-2026-125939](https://tracker.security.nixos.org/suggestions/by-id/93701) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125939))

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

**Valkey: Use-after-free of a freed client connection in the script debugger**
In Valkey before 7.2.17, 8.0.x before 8.0.14, 8.1.x before 8.1.13, 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, the script debugger stores the connection of the client that enabled it (SCRIPT DEBUG) in process-wide state and does not clear it when that client disconnects; later debugger sessions keep reading and writing through the freed connection. An authenticated user who can run SCRIPT DEBUG and EVAL can use this to crash the server, and the reclaimed allocation can be used to redirect execution and run arbitrary commands as the user the server runs as. In 9.1.x and 9.2.x the debugger is also activated for the whole process, so a new connection can receive another client's debugger stream and issue debugger commands inside that client's script.

### References

- https://github.com/valkey-io/valkey/pull/5596
- https://github.com/valkey-io/valkey/pull/5828
- https://github.com/valkey-io/valkey/security/advisories/GHSA-p238-8569-w725

## [CVE-2026-125941](https://tracker.security.nixos.org/suggestions/by-id/92952) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125941))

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

**Valkey: Heap buffer overflow in the argument splitter on tokens over 4 GiB, reachable through FUNCTION RESTORE**
In Valkey 8.1.x before 8.1.13, 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, sdsnsplitargs_internal() counts a token's length in an unsigned int, so a token longer than 4 GiB gets an undersized heap buffer and is then copied into it without a bound. An authenticated user who can run FUNCTION RESTORE can supply a compressed library of about 47 MiB whose first line expands to such a token, and write more than 4 GiB of attacker-chosen bytes past the buffer. This crashes the server, or can be used to read and overwrite other users' keys that the attacker's ACL denies. The host must be able to supply about 4.2 GiB of memory for the command; maxmemory does not prevent it.

### References

- https://github.com/valkey-io/valkey/pull/5823
- https://github.com/valkey-io/valkey/security/advisories/GHSA-7vjv-4h8c-pg64

## [CVE-2026-125940](https://tracker.security.nixos.org/suggestions/by-id/92965) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125940))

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

**Valkey: Use-after-free via RESTORE of a hash with a duplicate expired field**
In Valkey 9.0.x before 9.0.9, 9.1.x before 9.1.5 and 9.2.x before 9.2.2, RESTORE can load a hash that repeats an already-expired field, because the duplicate-field check in rdbLoadObject() treats expired entries as absent once the hash holds a field with a TTL. After an HSET on that field, active expiry frees one copy while the hash keeps pointing to it. An authenticated user who can run RESTORE and HSET on their own keys can use the dangling entry to read and overwrite heap memory that belongs to other keys, including keys their ACL denies, or to crash the server.

### References

- https://github.com/valkey-io/valkey/pull/5822
- https://github.com/valkey-io/valkey/security/advisories/GHSA-v7j2-rvg8-x4j5

## Affected packages

- `valkey` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+valkey+in%3Atitle))
  - 9.2.0@master
  - 9.1.3@release-26.05
  - 9.2.0@release-26.11

## Affected package maintainers

@Hythera, @debtquity, @kybe236, @MiniHarinn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603654

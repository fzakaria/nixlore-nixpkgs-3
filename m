From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba: security issues < 4.25.4
Date: Wed, 23 Dec 2026 11:27:05 +0000
Message-ID: <606365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606365
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4088)

## [CVE-2026-135115](https://tracker.security.nixos.org/suggestions/by-id/98874) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-135115))

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Samba: local privilege escalation via ncalrpc_as_system**
An **authentication bypass** issue has been found in the gensec_ncalrpc_update_internal function in auth/gensec/ncalrpc.c of the local RPC authentication in the **Samba** package. Samba grants NT AUTHORITY\SYSTEM when the caller’s Unix socket path is /root/ncalrpc_as_system. It records that path for a peer whose user id is the server’s own, and it leaves every other peer’s bind path unchanged. A low-privileged local attacker or user who can create a private mount namespace binds a socket at that path and connects to Samba’s local RPC socket. On an Active Directory domain controller, the directory then accepts that session’s reads, changes, and deletes. On a file server, the session can read local account password hashes and change local accounts, the registry, and share configuration. This discloses directory data and local account password hashes. The attacker can change or delete directory objects and, on a file server, local accounts, the registry, and share configuration. The attacker can make the directory unavailable, and can end current file-service client connections.

### References

- https://bugzilla.samba.org/show_bug.cgi?id=16505
- [RHBZ#2583118](https://bugzilla.redhat.com/show_bug.cgi?id=2583118) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-135115 (`x_refsource_REDHAT`, `vdb-entry`)
- https://www.samba.org/samba/security/CVE-2026-135115.html

## [CVE-2026-125632](https://tracker.security.nixos.org/suggestions/by-id/99676) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125632))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Samba: unauthenticated heap disclosure in the svcctl rpc service**
A **heap-based buffer over-read** vulnerability has been found in the _svcctl_QueryServiceStatusEx function in srv_svcctl_nt.c of the svcctl service in the **Samba** package. The server stores the service status in a short internal buffer, and the reply sends the full length the client requested from that buffer. A network attacker or user can connect to the server without an account and request the status of a built-in service. When that request asks for more than 36 bytes, up to 8192 bytes, the reply includes the service status and a limited amount of other memory from the process that handled the request. This discloses that memory to the attacker which may include sensitive data.

### References

- https://bugzilla.samba.org/show_bug.cgi?id=16247
- [RHBZ#2600774](https://bugzilla.redhat.com/show_bug.cgi?id=2600774) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-125632 (`x_refsource_REDHAT`, `vdb-entry`)
- https://www.samba.org/samba/security/CVE-2026-125632.html

## Affected packages

- `samba` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba+in%3Atitle))
  - 4.25.1@master
  - 4.25.1@release-26.05
  - 4.25.1@release-26.11
- `samba4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4+in%3Atitle))
  - 4.25.1@master
  - 4.25.1@release-26.05
  - 4.25.1@release-26.11
- `sambaFull` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sambaFull+in%3Atitle))
  - 4.25.1@master
  - 4.25.1@release-26.05
  - 4.25.1@release-26.11
- `samba4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4Full+in%3Atitle))
  - 4.25.1@master
  - 4.25.1@release-26.05
  - 4.25.1@release-26.11

## Affected package maintainers

@aneeshusa

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606365

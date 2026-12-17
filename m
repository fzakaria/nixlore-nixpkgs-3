From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup: security issues < 2.8.9
Date: Thu, 17 Dec 2026 10:07:08 +0000
Message-ID: <603619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603619
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3983)

## [CVE-2026-154197](https://tracker.security.nixos.org/suggestions/by-id/95416) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154197))

**7.0 HIGH** | CVSS:3.1/AV:P/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: luks cipher spec spaces allow device-mapper table injection**
A flaw was found in cryptsetup. An attacker who provides a crafted Linux Unified Key Setup (LUKS) disk image or modifies a disk header can exploit this vulnerability when a user or administrator opens the volume. By inserting unvalidated spaces into the cipher parameter string, the attacker can manipulate disk mapping settings during initialization. This allows the attacker to read or overwrite arbitrary data on other storage devices on the system.

### References

- [RHBZ#2600588](https://bugzilla.redhat.com/show_bug.cgi?id=2600588) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154197 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154196](https://tracker.security.nixos.org/suggestions/by-id/94998) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154196))

**5.1 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: luks2 in-place encryption leaves plaintext before data offset**
A flaw was found in cryptsetup. An unauthorized individual with read access to the underlying raw storage device can retrieve unencrypted sensitive data left on the disk following an in-place disk encryption operation. Under non-default re-encryption parameters, cryptsetup fails to completely overwrite the original data area after relocating it, leading to an information disclosure of residual plaintext.

### References

- [RHBZ#2600587](https://bugzilla.redhat.com/show_bug.cgi?id=2600587) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-154196 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154191](https://tracker.security.nixos.org/suggestions/by-id/95036) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154191))

**5.9 MEDIUM** | CVSS:3.1/AV:P/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: luks2 digest verification bypass via forged reencryption recovery**
A flaw was found in cryptsetup. An attacker with write access to the raw Linux Unified Key Setup (LUKS2) header of a closed storage device can supply a malformed header digest that improperly bypasses verification checks. When an authorized user subsequently unlocks the volume using a valid passphrase, cryptsetup may execute unintended in-place data decryption and store subsequent data writes in plaintext. This results in information disclosure and compromised data integrity on encrypted volumes.

### References

- [RHBZ#2600521](https://bugzilla.redhat.com/show_bug.cgi?id=2600521) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154191 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154198](https://tracker.security.nixos.org/suggestions/by-id/95403) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154198))

**4.0 MEDIUM** | CVSS:3.1/AV:P/AC:H/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: luks1 null cipher detection bypass stores volume key unencrypted**
A flaw was found in cryptsetup. An attacker with write access to a raw Linux Unified Key Setup (LUKS) header can tamper with cipher configuration fields to bypass encryption validation checks. When a user subsequently unlocks the storage volume or adds a key slot, cryptsetup fails to enforce proper encryption, resulting in sensitive data disclosure through unencrypted key storage or plaintext writes.

### References

- [RHBZ#2600591](https://bugzilla.redhat.com/show_bug.cgi?id=2600591) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-154198 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154192](https://tracker.security.nixos.org/suggestions/by-id/95781) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154192))

**5.6 MEDIUM** | CVSS:3.1/AV:P/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: luks2 backup segments outside reencryption allow silent decryption**
A flaw was found in cryptsetup. An attacker with direct write access to a closed Linux Unified Key Setup (LUKS2) disk header can insert unauthorized reencryption metadata. When the device owner later executes a reencryption command, cryptsetup processes the tampered metadata without proper validation. This can result in the silent decryption of the storage volume, leading to full data disclosure.

### References

- [RHBZ#2600579](https://bugzilla.redhat.com/show_bug.cgi?id=2600579) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154192 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154194](https://tracker.security.nixos.org/suggestions/by-id/95716) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154194))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: keyring lookup ignores key owner, leaking volume key to other users**
A flaw was found in cryptsetup. An unprivileged local user can exploit this issue by creating a shared kernel keyring with a matching name prior to an administrator opening a Linux Unified Key Setup (LUKS) volume with key-linking enabled. Because cryptsetup fails to verify key ownership during lookup, it may store the volume key in the user-controlled keyring, resulting in information disclosure of sensitive encryption keys.

### References

- [RHBZ#2600583](https://bugzilla.redhat.com/show_bug.cgi?id=2600583) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154194 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154195](https://tracker.security.nixos.org/suggestions/by-id/95413) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154195))

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Cryptsetup: cryptsetup: heap buffer overflow in opal activation via oversized opal_key_size**
A flaw was found in cryptsetup. A local attacker could exploit this vulnerability by persuading a user or administrator to open a specially crafted Linux Unified Key Setup (LUKS2) storage volume on a system with OPAL self-encrypting drive support. Processing the oversized key triggers a heap buffer overflow during volume activation, which could allow an attacker to execute arbitrary code or cause a denial of service (DoS) with root privileges.

### References

- [RHBZ#2600585](https://bugzilla.redhat.com/show_bug.cgi?id=2600585) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-154195 (`vdb-entry`, `x_refsource_REDHAT`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## [CVE-2026-154193](https://tracker.security.nixos.org/suggestions/by-id/95784) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154193))

**4.8 MEDIUM** | CVSS:3.1/AV:P/AC:H/PR:N/UI:R/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Cryptsetup: cryptsetup: forged luks2 hw-opal segment discloses the volume key to the drive**
A flaw was found in cryptsetup. An attacker with write access to an unmounted encrypted volume header can insert a forged hardware encryption segment. When an authorized user subsequently unlocks the volume, cryptsetup improperly validates the segment attributes and transmits the volume encryption key to the storage drive interface. This allows an attacker with access to the host-device interface, such as compromised storage backend firmware or a malicious host system, to obtain the encryption key and compromise protected data.

### References

- [RHBZ#2600581](https://bugzilla.redhat.com/show_bug.cgi?id=2600581) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-154193 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
Fixed in 2.8.9
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.8/v2.8.9-ReleaseNotes
```
## Affected packages

- `cryptsetup` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cryptsetup+in%3Atitle))
  - 2.8.8@master
  - 2.8.6@release-26.05
  - 2.8.8@release-26.11

## Affected package maintainers

@numinit

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603619

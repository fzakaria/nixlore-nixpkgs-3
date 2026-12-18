From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: 2026-12-17 security releases
Date: Fri, 18 Dec 2026 16:36:09 +0000
Message-ID: <604294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604294
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4080)

## [CVE-2026-150690](https://tracker.security.nixos.org/suggestions/by-id/96197) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150690))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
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
- Modified Attack Requirement (MAT): Present (P)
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

**OPcache shared cache type confusion can crash PHP workers**
OPcache shared cache type confusion can crash PHP workers.

OPcache lets processes or threads read its shared script cache while another one adds or changes an entry. A new entry can become visible before all its fields are set, and the data pointer of a changed entry and the flag describing it are updated separately, so a reader can treat an entry as a compiled script and access invalid memory. An unauthenticated remote attacker can increase the chance of a worker crash by sending concurrent requests while previously uncached scripts are loaded, for example during a deployment. An invalid alias chain can make further requests fail until the cache is cleared.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-846w-7xwm-8x7c (`vendor-advisory`)

## [CVE-2026-150387](https://tracker.security.nixos.org/suggestions/by-id/96232) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150387))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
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
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**PHP-FPM sample status page XSS via status values inserted as HTML**
PHP-FPM sample status page XSS via status values inserted as HTML.

The sample status page installed with PHP-FPM (status.html) inserts the values of the JSON status response into the page as HTML. An unauthenticated remote attacker can place markup in a worker's scoreboard entry, for example through the query string of an ordinary request to any PHP script of the pool, and it runs as JavaScript in the browser of an operator who later loads status data in that page. The status endpoint has to be enabled and the operator has to serve the page, which is not done by default. The script can read the status data and, on an origin shared with an application, act with the operator's session.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-q8fm-p8fx-h6r6 (`vendor-advisory`)

## [CVE-2026-151112](https://tracker.security.nixos.org/suggestions/by-id/96391) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151112))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**PDO Firebird BLOB fetch can return uninitialized memory**
PDO Firebird BLOB fetch can return uninitialized memory.

When fetching a BLOB column, the PDO Firebird driver allocates a string of the length announced by the server without clearing it, and returns it with that length even when fewer bytes are delivered or reading the BLOB fails. A malicious or compromised Firebird server, or an attacker impersonating it on the network path, can thereby make the column value contain a chosen amount of stale heap memory, which can hold data of earlier requests and heap addresses. The memory is disclosed only if the application sends the value somewhere the attacker can read it, for example back to the database or in a response.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-jh9v-8282-q3w8 (`vendor-advisory`)

## [CVE-2026-128988](https://tracker.security.nixos.org/suggestions/by-id/96432) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-128988))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Shell escaping bypass with legacy charsets can lead to command injection**
Shell escaping bypass with legacy charsets can lead to command injection.

escapeshellcmd(), escapeshellarg() and the escaping of the fifth argument of mail() copy the bytes of a multibyte character, as determined by the LC_CTYPE locale, without checking them for shell metacharacters, and assume that the shell uses the same charset. With a charset whose trail bytes include ASCII, such as GBK, GB18030, Big5 or Shift_JIS, selected with setlocale(), inherited by a locale-aware /bin/sh such as bash, or used as a double-byte Windows ANSI code page, a metacharacter or the closing quote can remain unescaped. An attacker who controls data escaped this way for a shell command can execute arbitrary commands with the privileges of the PHP process.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-8w5p-3fr7-83xp (`vendor-advisory`)

## [CVE-2026-151070](https://tracker.security.nixos.org/suggestions/by-id/96633) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151070))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**MySQL string escaping bypass with the gb18030 charset can lead to SQL injection**
MySQL string escaping bypass with the gb18030 charset can lead to SQL injection.

The MySQL native driver (mysqlnd) does not escape a gb18030 lead byte that is not followed by a valid continuation, so the MySQL server can combine it with the backslash that PHP adds in front of a following quote. On a connection that uses the gb18030 character set, an attacker who controls a string that is escaped with mysqli_real_escape_string() or PDO::quote(), or bound to a PDO_MySQL emulated prepared statement (the default), can end the string literal and inject SQL, which can expose or modify data in the database. Statements prepared on the server and other connection character sets are not affected.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-2pc2-jj6q-5rph (`vendor-advisory`)

## [CVE-2026-151056](https://tracker.security.nixos.org/suggestions/by-id/96658) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151056))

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

**SOAP WSDL schema group references resolved without a depth limit can crash PHP**
SOAP WSDL schema group references resolved without a depth limit can crash PHP.

The SOAP extension follows xsd:group and xsd:attributeGroup references in the schema of a WSDL document without a depth limit. A group that refers back to itself, or a long chain of groups that refer to one another, exhausts the native stack and terminates the PHP process. An attacker who controls a WSDL that an application loads with SoapClient or SoapServer, for example through a malicious SOAP service, a WSDL fetched over plain HTTP or a WSDL location supplied by users, can crash the process handling the request. On thread-based deployments other requests in the same process fail as well.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-2j6r-mvv5-p6pf (`vendor-advisory`)

## [CVE-2026-151055](https://tracker.security.nixos.org/suggestions/by-id/96738) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151055))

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

**SOAP WSDL schema attribute that refers to itself can crash PHP**
SOAP WSDL schema attribute that refers to itself can crash PHP.

The SOAP extension accepts a top-level xsd:attribute declaration with a ref instead of a name in the schema of a WSDL document and stores it under the name it refers to. Resolving the reference then finds the declaration itself and recurses until the native stack is exhausted and the PHP process is terminated. An attacker who controls a WSDL that an application loads with SoapClient or SoapServer, for example through a malicious SOAP service, a WSDL fetched over plain HTTP or a WSDL location supplied by users, can crash the process handling the request. On thread-based deployments other requests in the same process fail as well.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-m3cq-rxj5-32q9 (`vendor-advisory`)

## [CVE-2026-150185](https://tracker.security.nixos.org/suggestions/by-id/95973) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150185))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Stale multibyte state in shell escaping can hang requests on ZTS builds**
Stale multibyte state in shell escaping can hang requests on ZTS builds.

On thread-safe (ZTS) builds, escapeshellarg() and escapeshellcmd() keep the multibyte conversion state of the worker thread between calls and requests. An argument that ends in an incomplete multibyte character, escaped after the application selected a multibyte locale such as GBK, GB18030, Big5 or Shift_JIS with setlocale(), leaves that state pending. Once the locale is restored at the end of the request, the next call to either function on the same thread can hang. An attacker who controls such an argument can hang the worker threads one by one until the server is restarted. Non-thread-safe builds with glibc are not affected.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-m3cg-vcm6-v2vc (`vendor-advisory`)

## [CVE-2026-150630](https://tracker.security.nixos.org/suggestions/by-id/96550) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150630))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**PHP Apache module memory corruption after an included script is aborted**
PHP Apache module memory corruption after an included script is aborted.

PHP running as an Apache module (apache2handler) continues executing a script after a PHP script that it included through virtual() or a server-side include was aborted by a fatal error, an exceeded execution time limit or, unless ignore_user_abort is enabled, a closed client connection. The aborted include leaves shared variables and the VM stack in an invalid state, so the including script can access freed values or write out of bounds. A remote attacker who can abort such an include may crash the worker, disclose process memory or execute arbitrary code with the privileges of the Apache worker. PHP-FPM and PHP-CGI are not affected.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-q3c8-9r63-7m6r (`vendor-advisory`)

## [CVE-2026-151083](https://tracker.security.nixos.org/suggestions/by-id/96593) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151083))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**Mysqlnd over-reads in greeting and column definition packets**
Mysqlnd over-reads in greeting and column definition packets.

The MySQL native driver (mysqlnd), used by mysqli and PDO_MySQL, reads past the end of a server greeting packet that ends inside the authentication scramble, and of a result set column definition packet that is one byte short. A malicious or compromised MySQL server, or an attacker impersonating it, can recover up to 11 bytes of stale stack or heap memory per connection from the mysql_native_password response of the client if it knows the account password or its stored hash, and can learn whether one byte after a column definition has a specific value. No memory is written.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-588p-2r25-9crr (`vendor-advisory`)

## [CVE-2026-150728](https://tracker.security.nixos.org/suggestions/by-id/96665) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150728))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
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

**Session files handler leaks path existence in strict mode**
Session files handler leaks path existence in strict mode.

With session.use_strict_mode enabled, which is not the default, the files session handler checks whether a supplied session ID exists before validating its characters. A session ID that contains directory traversal sequences makes this check reach paths outside session.save_path, and the response, including whether PHP sends a new session cookie, shows whether the path exists. An unauthenticated remote attacker can thus test for the existence of files and directories accessible to PHP, provided that a known, traversable directory whose name begins with sess_ exists in the session storage location. File contents are not disclosed.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-8mvj-9vcm-2r68 (`vendor-advisory`)

## [CVE-2024-8928](https://tracker.security.nixos.org/suggestions/by-id/96751) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2024-8928))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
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
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Temporary files left behind by aborted requests can fill the disk**
Temporary files left behind by aborted requests can fill the disk.

PHP stores uploaded files and buffered request bodies in temporary files before the script starts. The CGI, FPM and LiteSpeed SAPIs skip request shutdown when request startup fails, for example when parsing a multipart request exceeds memory_limit after its file parts have been written, so these files are never removed. An unauthenticated remote attacker can repeat such a request and exhaust disk space or inodes in the upload or system temporary directory. Uploads require file_uploads, which is enabled by default. Temporary files are also left behind when the hard timeout or the hard memory limit terminates the PHP process.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- http://www.openwall.com/lists/oss-security/2025/04/13/2
- https://github.com/php/php-src/security/advisories/GHSA-626f-5vcj-8h2p (`vendor-advisory`)

## [CVE-2026-151113](https://tracker.security.nixos.org/suggestions/by-id/96253) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151113))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**PHP Apache module use-after-free during internal redirects**
PHP Apache module use-after-free during internal redirects.

PHP running as an Apache module (apache2handler) can start and shut down a second PHP request when Apache internally redirects a request that PHP is still handling. The nested shutdown frees memory and request state that the first request continues to use. When a local ErrorDocument 400 is handled by PHP, an unauthenticated remote attacker can trigger this with a chunked multipart request with malformed framing sent to any PHP script, which can crash the worker and may allow arbitrary code execution. Other internal redirects, such as a PHP-backed ErrorDocument 500, need a trigger in the application. PHP-FPM and PHP-CGI are not affected.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-6mvj-rw88-vq2q (`vendor-advisory`)

## [CVE-2026-150739](https://tracker.security.nixos.org/suggestions/by-id/96397) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150739))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:H/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Unbounded loop in DateTimeZone::getTransitions() can lead to denial of service**
Unbounded loop in DateTimeZone::getTransitions() can lead to denial of service.

DateTimeZone::getTransitions() and timezone_transitions_get() compute the daylight saving transitions of a time zone year by year up to the requested end timestamp, without limiting the number of years. An application that passes a request-controlled timestamp to them for a time zone with a daylight saving rule allows an attacker to keep a PHP worker at full CPU load for hours or indefinitely, or to make it allocate memory until the hard memory limit terminates the process, which on thread-safe builds ends every request the process serves. Calls without arguments are not affected. Only availability is affected.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-2cjx-4p9f-p5vq (`vendor-advisory`)

## [CVE-2026-150691](https://tracker.security.nixos.org/suggestions/by-id/96399) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-150691))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**JIT memory corruption after a process is terminated during a compilation**
JIT memory corruption after a process is terminated during a compilation.

While the OPcache JIT compiles a function or a trace at run time, it stores pointers to memory of the compiling process in shared memory. If that process is terminated before the compilation finishes, other PHP processes sharing the OPcache instance, as with PHP-FPM or the Apache module, use the stale pointers in their own compilations. They crash until PHP is restarted, or corrupt memory, which may allow remote code execution. The JIT has to be enabled, which is not the default, and an attacker cannot cause the termination directly. It can follow from an unrelated crash on a threaded server or from request_terminate_timeout in PHP-FPM.

This issue affects PHP versions before 8.2.37, 8.3.* before 8.3.38, 8.4.* before 8.4.29, 8.5.* before 8.5.14 and 8.6.* before 8.6.1.

### References

- https://github.com/php/php-src/security/advisories/GHSA-72xx-jh52-448m (`vendor-advisory`)

## Affected packages

- `php82` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82+in%3Atitle))
  - 8.2.37@release-26.05
- `php83` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83+in%3Atitle))
  - 8.3.38@master
  - 8.3.38@release-26.05
  - 8.3.38@release-26.11
- `php84` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84+in%3Atitle))
  - 8.4.29@master
  - 8.4.29@release-26.05
  - 8.4.29@release-26.11
- `php85` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php85+in%3Atitle))
  - 8.5.14@master
  - 8.5.14@release-26.05
  - 8.5.14@release-26.11
- `php86` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php86+in%3Atitle))
  - 8.6.1@master
  - 8.6.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604294

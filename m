From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.puma: security issues < 8.0.6
Date: Sat, 02 Jan 2027 13:24:24 +0000
Message-ID: <610557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610557
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0012)

## [CVE-2026-162792](https://tracker.security.nixos.org/suggestions/by-id/103188) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162792))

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

**Puma: `ssl_cipher_filter` values containing `+` are decoded to a wider cipher list**
Puma is a Ruby/Rack web server built for parallelism. From 3.12.0 until 7.2.2 and 8.0.3, Puma decodes SSL bind query values as HTML form data, converting a literal + in ssl_cipher_filter into a space before passing the expression to OpenSSL. Because plus means intersection and space means union in an OpenSSL cipher string, a configured filter such as AES+SHA can accept many more cipher suites than intended, including suites without forward secrecy, without a warning or visible startup change; filters without plus signs, TLS 1.3 ssl_ciphersuites, and JRuby ssl_cipher_list are not affected. This issue is fixed in versions 7.2.2 and 8.0.3.

### References

- [https://github.com/puma/puma/pull/1478](https://github.com/puma/puma/pull/1478) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.2](https://github.com/puma/puma/releases/tag/v7.2.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.3](https://github.com/puma/puma/releases/tag/v8.0.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-r885-m39c-939g](https://github.com/puma/puma/security/advisories/GHSA-r885-m39c-939g) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368](https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/aec91bca52e4f6804f882fd4d9313dc60f4043e3](https://github.com/puma/puma/commit/aec91bca52e4f6804f882fd4d9313dc60f4043e3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1](https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1) (`x_refsource_MISC`)

## [CVE-2026-162730](https://tracker.security.nixos.org/suggestions/by-id/103214) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162730))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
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
- Modified Attack Requirement (MAT): Present (P)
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

**Puma: Chunked request bodies with very small chunks allow one client to stall other connections**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.5, 8.0.6, 8.1.5, and 8.2.1, Puma reads and decodes Transfer-Encoding: chunked request bodies in Client#read_chunked_body and Client#eagerly_finish until the socket becomes empty. An unauthenticated client that continuously sends 1-byte chunks at least as fast as one server CPU core can decode them can keep the reactor thread inside the read loop, delaying connections held by that reactor while complete requests arriving in one read on a new plain TCP connection may still be served. Sending more concurrent streams than the configured number of threads can instead occupy every thread-pool worker. Directly reachable deployments and deployments behind a layer-4 load balancer are affected, whereas an HTTP reverse proxy that buffers or re-chunks request bodies removes the demonstrated trigger. This issue is fixed in versions 7.2.5, 8.0.6, 8.1.5, and 8.2.1.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.5](https://github.com/puma/puma/releases/tag/v7.2.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.6](https://github.com/puma/puma/releases/tag/v8.0.6) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.5](https://github.com/puma/puma/releases/tag/v8.1.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.2.1](https://github.com/puma/puma/releases/tag/v8.2.1) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-g9rf-rjhq-wqqj](https://github.com/puma/puma/security/advisories/GHSA-g9rf-rjhq-wqqj) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/1217818a01fd6e57a2b0276f1f0b527695c5288c](https://github.com/puma/puma/commit/1217818a01fd6e57a2b0276f1f0b527695c5288c) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/5af2c0b47d54383a4c4226decc88c3d5ba420981](https://github.com/puma/puma/commit/5af2c0b47d54383a4c4226decc88c3d5ba420981) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/8db4603f7d368e594a52bbb93fd8dfb47c5509f6](https://github.com/puma/puma/commit/8db4603f7d368e594a52bbb93fd8dfb47c5509f6) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/da6c3995646647af11e43bed040c53ad6e443d98](https://github.com/puma/puma/commit/da6c3995646647af11e43bed040c53ad6e443d98) (`x_refsource_MISC`)

## [CVE-2026-162782](https://tracker.security.nixos.org/suggestions/by-id/103467) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162782))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**Puma: Error log includes unescaped request data, allowing clients to add log lines and terminal escape sequences**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.4, 8.0.5, and 8.1.3, ErrorLogger#title in lib/puma/error_logger.rb writes the request target, protocol version, and exception message of an HTTP parse error entry to the error log, which is stderr by default, without escaping control characters. An unauthenticated client can send a request target containing terminal escape sequences, which are written to the log on every Ruby version. On Ruby 3.0, Ruby 3.1, and JRuby 9.4, where Exception#inspect does not escape line breaks, each line of a request with a malformed header is also written as a separate log line, allowing the client to add entries that appear to come from Puma or the application. Existing log entries are not modified or removed. This issue is fixed in versions 7.2.4, 8.0.5, and 8.1.3.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.4](https://github.com/puma/puma/releases/tag/v7.2.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.5](https://github.com/puma/puma/releases/tag/v8.0.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.3](https://github.com/puma/puma/releases/tag/v8.1.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-rhp6-mwcq-4p4c](https://github.com/puma/puma/security/advisories/GHSA-rhp6-mwcq-4p4c) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/53eec58a15ff03858b03690a7d25caea9ad81a38](https://github.com/puma/puma/commit/53eec58a15ff03858b03690a7d25caea9ad81a38) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/558d386b89e260e1fc95d03ae49c10c1d71c8ec0](https://github.com/puma/puma/commit/558d386b89e260e1fc95d03ae49c10c1d71c8ec0) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c7ad184593c9d6bb97a2fce1ed9a2f1a6c823e19](https://github.com/puma/puma/commit/c7ad184593c9d6bb97a2fce1ed9a2f1a6c823e19) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/cd0c5dd05bcd21fc8bbf21c2031090a7945666de](https://github.com/puma/puma/commit/cd0c5dd05bcd21fc8bbf21c2031090a7945666de) (`x_refsource_MISC`)

## [CVE-2026-162797](https://tracker.security.nixos.org/suggestions/by-id/103569) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162797))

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

**Puma: Graceful shutdown waits indefinitely on trickled request bodies**
Puma is a Ruby/Rack web server built for parallelism. From 5.0.0 until 7.2.2 and 8.0.3, single-mode Puma with the default force_shutdown_after :forever hands incomplete requests to the thread pool during graceful shutdown and applies only a per-read timeout that restarts whenever another byte arrives. An unauthenticated client can trickle headers, a large Content-Length body, or a chunked body to keep a request in progress indefinitely, preventing the process from exiting and delaying deploys, restarts, or recovery; cluster mode, a finite force_shutdown_after, and request-buffering proxies bound or prevent the behavior. This issue is fixed in versions 7.2.2 and 8.0.3.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.2](https://github.com/puma/puma/releases/tag/v7.2.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.3](https://github.com/puma/puma/releases/tag/v8.0.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-jm4r-w4xx-qxw7](https://github.com/puma/puma/security/advisories/GHSA-jm4r-w4xx-qxw7) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368](https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/92ba15fb133e3fe99d49aee1671e665e3fbed433](https://github.com/puma/puma/commit/92ba15fb133e3fe99d49aee1671e665e3fbed433) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1](https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1) (`x_refsource_MISC`)

## [CVE-2026-162794](https://tracker.security.nixos.org/suggestions/by-id/103580) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162794))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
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
- Modified Attack Requirement (MAT): Present (P)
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

**Puma: Reactor blocks on `100 Continue` writes to clients that stop reading, stalling other connections**
Puma is a Ruby/Rack web server built for parallelism. From 3.8.0 until 7.2.2 and 8.0.3, Puma can perform blocking, timeout-free writes from its single reactor thread when sending HTTP/1.1 100 Continue, 408 Request Timeout, or parse-error responses. An unauthenticated client can pipeline a request that fills the connection send buffer, stop reading, and then cause a reactor-path response write to block, preventing that worker from reading or timing out keep-alive, partially received, and TLS-handshake connections; complete one-read requests may still be served, and a response-buffering reverse proxy prevents the demonstrated trigger. This issue is fixed in versions 7.2.2 and 8.0.3.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.2](https://github.com/puma/puma/releases/tag/v7.2.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.3](https://github.com/puma/puma/releases/tag/v8.0.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-xw3h-pgr9-3vg7](https://github.com/puma/puma/security/advisories/GHSA-xw3h-pgr9-3vg7) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368](https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/34d6c849ad04480f32f38c1b469dd49a15ada228](https://github.com/puma/puma/commit/34d6c849ad04480f32f38c1b469dd49a15ada228) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1](https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1) (`x_refsource_MISC`)

## [CVE-2026-162795](https://tracker.security.nixos.org/suggestions/by-id/103611) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162795))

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

**Puma: Reactor timeout queue loses order, letting a slow client keep other connections open past their timeout**
Puma is a Ruby/Rack web server built for parallelism. From 5.0.3 until 7.2.2 and 8.0.3, Puma sorts the reactor’s waiting-connection queue only when new connections arrive but extends an existing connection’s first_data_timeout or persistent_timeout deadline whenever it sends data. An unauthenticated client that sends roughly one byte per timeout interval without completing a request can remain at the queue front with a future deadline, preventing expired connections behind it from being closed and causing them to retain file descriptors and memory until the attacker stops or new traffic re-sorts the queue; the default configuration is affected. This issue is fixed in versions 7.2.2 and 8.0.3.

### References

- [https://github.com/puma/puma/pull/2279](https://github.com/puma/puma/pull/2279) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.2](https://github.com/puma/puma/releases/tag/v7.2.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.3](https://github.com/puma/puma/releases/tag/v8.0.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-m5xw-3hrw-qcmf](https://github.com/puma/puma/security/advisories/GHSA-m5xw-3hrw-qcmf) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368](https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/34d6c849ad04480f32f38c1b469dd49a15ada228](https://github.com/puma/puma/commit/34d6c849ad04480f32f38c1b469dd49a15ada228) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1](https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1) (`x_refsource_MISC`)

## [CVE-2026-162729](https://tracker.security.nixos.org/suggestions/by-id/103614) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162729))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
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
- Modified Attack Requirement (MAT): Present (P)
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

**Puma: Whitespace trimming in request parsing takes quadratic time on JRuby, Ruby 3.0 and Ruby 3.1, allowing one request to stall other connections**
Puma is a Ruby/Rack web server built for parallelism. From 6.6.1 until 7.2.5, 8.0.6, 8.1.5, and 8.2.1, Puma running on JRuby, Ruby 3.0, or Ruby 3.1 uses an end-anchored regular expression with quadratic failed-match behavior when formatting the error for a malformed request-line protocol. The same mechanism affects Transfer-Encoding list-element trimming from 7.0.0 and the chunk size before a chunk extension in 8.2.0. An unauthenticated client that reaches Puma directly or through a layer-4 load balancer can supply a long blank run followed by another character, consuming a worker or reactor thread for many seconds and delaying other connections; a header value may be up to about 80 KB, while the request-line and chunk-size forms must arrive in one read of at most 64 KB. Ruby 3.2 and later and TruffleRuby are not affected, and an HTTP reverse proxy that rejects oversized lines prevents the demonstrated requests from reaching Puma. This issue is fixed in versions 7.2.5, 8.0.6, 8.1.5, and 8.2.1.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.5](https://github.com/puma/puma/releases/tag/v7.2.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.6](https://github.com/puma/puma/releases/tag/v8.0.6) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.5](https://github.com/puma/puma/releases/tag/v8.1.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.2.1](https://github.com/puma/puma/releases/tag/v8.2.1) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-9qvr-mjr2-xx79](https://github.com/puma/puma/security/advisories/GHSA-9qvr-mjr2-xx79) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/4346788af7e6664d05a58f41e93a9e340d1cf96b](https://github.com/puma/puma/commit/4346788af7e6664d05a58f41e93a9e340d1cf96b) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/97a111b23f93d5f0ce184c92060a1bf47e90b6e9](https://github.com/puma/puma/commit/97a111b23f93d5f0ce184c92060a1bf47e90b6e9) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/cc36239647a260d377d61b86733baa4ffb14f85b](https://github.com/puma/puma/commit/cc36239647a260d377d61b86733baa4ffb14f85b) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/db7d93a9805ea819d23a6ecacdd8d6534d541f74](https://github.com/puma/puma/commit/db7d93a9805ea819d23a6ecacdd8d6534d541f74) (`x_refsource_MISC`)

## [CVE-2026-162778](https://tracker.security.nixos.org/suggestions/by-id/103424) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162778))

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

**Puma: Control server returns stack traces to clients without the control token**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.4, 8.0.5, and 8.1.3, Puma starts an optional TCP or TLS control server without passing the configured environment, causing malformed requests that fail during parsing before the control application checks its token to receive error bodies containing Ruby stack traces in every environment, including production. An unauthenticated client that can reach the control listener can learn absolute Puma and Ruby installation paths, Puma version information, and internal file names and line numbers; Unix-socket control servers are outside the advisory's remote-attacker model. This issue is fixed in versions 7.2.4, 8.0.5, and 8.1.3.

### References

- [https://github.com/puma/puma/issues/256](https://github.com/puma/puma/issues/256) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.4](https://github.com/puma/puma/releases/tag/v7.2.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.5](https://github.com/puma/puma/releases/tag/v8.0.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.3](https://github.com/puma/puma/releases/tag/v8.1.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-7q89-p6pc-544r](https://github.com/puma/puma/security/advisories/GHSA-7q89-p6pc-544r) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/3375c7ba251c4186999d783bda7f3693347daaf5](https://github.com/puma/puma/commit/3375c7ba251c4186999d783bda7f3693347daaf5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/53d98af685d978be0d8a67cba2320126fd65b57a](https://github.com/puma/puma/commit/53d98af685d978be0d8a67cba2320126fd65b57a) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/e6e00a81be54e54b3b3955cf016202ee25166111](https://github.com/puma/puma/commit/e6e00a81be54e54b3b3955cf016202ee25166111) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/ea76637da3002a8441508c5dbfd62c6236a0b709](https://github.com/puma/puma/commit/ea76637da3002a8441508c5dbfd62c6236a0b709) (`x_refsource_MISC`)

## [CVE-2026-162785](https://tracker.security.nixos.org/suggestions/by-id/103460) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162785))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Puma: JRuby HTTP parser lets request headers change the request path and query string, bypassing proxy URL rules**
Puma is a Ruby/Rack web server built for parallelism. From 8.0.0 until 8.0.4 and 8.1.2, Puma's JRuby HTTP parser matches incoming header names against request-line environment keys, allowing unauthenticated headers such as Query-String and Request-Path to overwrite QUERY_STRING and PATH_INFO. An application behind a proxy, WAF, or firewall that makes decisions from the original request line can therefore receive a different path or query from the value evaluated by the intermediary; MRI and Puma 7.x on JRuby are not affected. This issue is fixed in versions 8.0.4 and 8.1.2.

### References

- [https://github.com/puma/puma/pull/3838](https://github.com/puma/puma/pull/3838) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.4](https://github.com/puma/puma/releases/tag/v8.0.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.2](https://github.com/puma/puma/releases/tag/v8.1.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-rhww-p99c-hgj9](https://github.com/puma/puma/security/advisories/GHSA-rhww-p99c-hgj9) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/3e600c09e99ce54f6d25870f746af2d3ace78556](https://github.com/puma/puma/commit/3e600c09e99ce54f6d25870f746af2d3ace78556) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/4a9f725d6c7aaf7571b902189727de20cd2b5d40](https://github.com/puma/puma/commit/4a9f725d6c7aaf7571b902189727de20cd2b5d40) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/80b87f37b534eefa169b7a6ed00e6a45124e0f89](https://github.com/puma/puma/commit/80b87f37b534eefa169b7a6ed00e6a45124e0f89) (`x_refsource_MISC`)

## [CVE-2026-162791](https://tracker.security.nixos.org/suggestions/by-id/103513) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162791))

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

**Puma: Accept loop retries without pausing when out of file descriptors, flooding the log**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.2 and 8.0.3, Puma immediately retries accept after EMFILE leaves a connection in the listen backlog, causing the still-readable listener to enter a tight loop that logs every failure. An unauthenticated client that can connect directly can hold enough idle connections to exhaust the process file descriptors, produce log data as fast as Puma can write it, potentially fill the disk, and cause a logging error to terminate the thread that accepts new connections; a proxy or load balancer that limits direct connections prevents the trigger. This issue is fixed in versions 7.2.2 and 8.0.3.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.2](https://github.com/puma/puma/releases/tag/v7.2.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.3](https://github.com/puma/puma/releases/tag/v8.0.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-rf6g-xhmp-gm7v](https://github.com/puma/puma/security/advisories/GHSA-rf6g-xhmp-gm7v) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368](https://github.com/puma/puma/commit/0a2a51afc71f4eb0a0f35f469e0940fbecea5368) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1](https://github.com/puma/puma/commit/c841f31bf089a2bed6d6802b0be1db02b21874c1) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/ff5393d76a6e59a7f3d82dc65768011e321fbfa6](https://github.com/puma/puma/commit/ff5393d76a6e59a7f3d82dc65768011e321fbfa6) (`x_refsource_MISC`)

## [CVE-2026-162781](https://tracker.security.nixos.org/suggestions/by-id/103653) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162781))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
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

**Puma: SSL bind with the localhost gem's certificate ignores verify_mode, allowing connections without a client certificate**
Puma is a Ruby/Rack web server built for parallelism. From 5.6.0 until 7.2.4, 8.0.5, and 8.1.3, an MRI Puma ssl:// or ssl_bind listener with no cert and key, a loaded localhost gem, and verify_mode=peer or verify_mode=force_peer builds its TLS context from the gem's certificate without applying the bind's remaining TLS options. A remote client can therefore connect without an acceptable client certificate, or with a certificate not signed by the configured ca; binds with their own certificate and key, JRuby, and the default non-SSL configuration are not affected. This issue is fixed in versions 7.2.4, 8.0.5, and 8.1.3.

### References

- [https://github.com/puma/puma/pull/2764](https://github.com/puma/puma/pull/2764) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v7.2.4](https://github.com/puma/puma/releases/tag/v7.2.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.5](https://github.com/puma/puma/releases/tag/v8.0.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.3](https://github.com/puma/puma/releases/tag/v8.1.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-r3wq-wqc8-m4pv](https://github.com/puma/puma/security/advisories/GHSA-r3wq-wqc8-m4pv) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/21dfc105c66a2184041fedc6642667fc01fef1aa](https://github.com/puma/puma/commit/21dfc105c66a2184041fedc6642667fc01fef1aa) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/b917db8cb7411917ae530a43aea6073605c461cb](https://github.com/puma/puma/commit/b917db8cb7411917ae530a43aea6073605c461cb) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c6becbc09567e5ecceeabd2a93ac46a9fcacc94f](https://github.com/puma/puma/commit/c6becbc09567e5ecceeabd2a93ac46a9fcacc94f) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/fbd386bdf8590de61143fd26969b74e70971e7a7](https://github.com/puma/puma/commit/fbd386bdf8590de61143fd26969b74e70971e7a7) (`x_refsource_MISC`)

## [CVE-2026-162783](https://tracker.security.nixos.org/suggestions/by-id/103669) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162783))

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

**Puma: Memory exhaustion with SSL connections**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.3, 8.0.4, and 8.1.2, Puma's MRI MiniSSL extension checks SSL_want_read() before SSL_get_error() after a fatal TLS record error, misclassifying the failure as a request for more data and retaining all subsequent client input in an OpenSSL buffer that is never read again. An unauthenticated client can therefore cause excessive memory consumption on an ssl:// or ssl_bind listener until first_data_timeout closes the connection; plain TCP and Unix binds and JRuby's separate TLS implementation are not affected. This issue is fixed in versions 7.2.3, 8.0.4, and 8.1.2.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.3](https://github.com/puma/puma/releases/tag/v7.2.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.4](https://github.com/puma/puma/releases/tag/v8.0.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.2](https://github.com/puma/puma/releases/tag/v8.1.2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-4v6q-hvv7-49h9](https://github.com/puma/puma/security/advisories/GHSA-4v6q-hvv7-49h9) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/2dda45560c5259e0782e0549b89c9e4e24e110c2](https://github.com/puma/puma/commit/2dda45560c5259e0782e0549b89c9e4e24e110c2) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/402d8a55489c6d069d73aff9a9af4ef9606f38e7](https://github.com/puma/puma/commit/402d8a55489c6d069d73aff9a9af4ef9606f38e7) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/a030ac7e67eacd921530a7671627d48c44f18422](https://github.com/puma/puma/commit/a030ac7e67eacd921530a7671627d48c44f18422) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/c3a59d0252b1921b38c15957d9a4948b3428e8cd](https://github.com/puma/puma/commit/c3a59d0252b1921b38c15957d9a4948b3428e8cd) (`x_refsource_MISC`)

## [CVE-2026-162779](https://tracker.security.nixos.org/suggestions/by-id/103410) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162779))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**Puma: Request path parsing allows HTTP requests to bypass proxy URL rules**
Puma is a Ruby/Rack web server built for parallelism. Prior to 7.2.4, 8.0.5, and 8.1.3, Puma parses an absolute-form request target with Ruby URI.parse, and URI::FTP#path removes a leading slash and decodes a leading %2F before Puma populates REQUEST_PATH and PATH_INFO. When a forwarding proxy or WAF applies a path-based rule to the target as written but passes an FTP-scheme absolute URI to Puma, an unauthenticated client can cause the application to receive a protected path different from the path evaluated by the intermediary; deployments without such a rule or with a proxy that rewrites the target to origin form are not affected. This issue is fixed in versions 7.2.4, 8.0.5, and 8.1.3.

### References

- [https://github.com/puma/puma/releases/tag/v7.2.4](https://github.com/puma/puma/releases/tag/v7.2.4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.0.5](https://github.com/puma/puma/releases/tag/v8.0.5) (`x_refsource_MISC`)
- [https://github.com/puma/puma/releases/tag/v8.1.3](https://github.com/puma/puma/releases/tag/v8.1.3) (`x_refsource_MISC`)
- [https://github.com/puma/puma/security/advisories/GHSA-w67v-xw8r-x55m](https://github.com/puma/puma/security/advisories/GHSA-w67v-xw8r-x55m) (`x_refsource_CONFIRM`)
- [https://github.com/puma/puma/commit/62b8d46cbaf4c123edfa3033bb18dcaeab93d16f](https://github.com/puma/puma/commit/62b8d46cbaf4c123edfa3033bb18dcaeab93d16f) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/8df7bb2b35e426127cb0f21da1e0f2f50bd19fa9](https://github.com/puma/puma/commit/8df7bb2b35e426127cb0f21da1e0f2f50bd19fa9) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/aed1722d072bed5ac4a02442e8a3cf06520541d4](https://github.com/puma/puma/commit/aed1722d072bed5ac4a02442e8a3cf06520541d4) (`x_refsource_MISC`)
- [https://github.com/puma/puma/commit/d595c7fca26ee3b326c1a5bb7e564f3d55bdfecb](https://github.com/puma/puma/commit/d595c7fca26ee3b326c1a5bb7e564f3d55bdfecb) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.puma+in%3Atitle))
  - 8.0.2@master
  - 8.0.2@release-26.11
- `rubyPackages_3_4.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.puma+in%3Atitle))
  - 8.0.2@master
  - 8.0.2@release-26.11
- `rubyPackages_4_0.puma` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.puma+in%3Atitle))
  - 8.0.2@master
  - 8.0.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610557

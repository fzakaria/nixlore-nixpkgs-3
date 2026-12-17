From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an oversized modulus or public exponent in Crypt::PK::RSA import_key
Date: Thu, 17 Dec 2026 12:36:05 +0000
Message-ID: <603710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603710
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4035)

## [CVE-2026-151776](https://tracker.security.nixos.org/suggestions/by-id/93999) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151776))

**CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an oversized modulus or public exponent in Crypt::PK::RSA import_key**
CryptX versions before 0.091_002 for Perl allow CPU exhaustion via an oversized modulus or public exponent in Crypt::PK::RSA import_key.

Crypt::PK::RSA provides RSA public key cryptography.

A key given as a hash of hex strings, a JWK or an ssh-rsa key has each component converted to a number before its size is compared with a fixed buffer, 1024 bytes for the modulus and 128 bytes for the public exponent. The conversion takes time quadratic in the component's length, so an oversized one is rejected only after that time is spent. A DER or PEM key has no limit on its public exponent. It is accepted, and each later public key operation takes time proportional to the exponent's length.

An attacker who can supply an RSA public key can make import_key, and each signature verification with a key it accepts, take seconds of CPU time.

### References

- https://metacpan.org/release/MIK/CryptX-0.092/changes (`release-notes`)
- http://www.openwall.com/lists/oss-security/2026/12/15/4
- https://github.com/DCIT/perl-CryptX/security/advisories/GHSA-qpmj-77hq-wc76 (`vendor-advisory`)
- https://github.com/DCIT/perl-CryptX/commit/aa0f11c1485b031c5a0e7e568e5e160d0caa1989.patch (`patch`)

## Affected packages

- `perlPackages.CryptX` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CryptX+in%3Atitle))
  - 0.089@master
  - 0.089@release-26.05
  - 0.089@release-26.11
- `perl5Packages.CryptX` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CryptX+in%3Atitle))
  - 0.089@master
  - 0.089@release-26.05
  - 0.089@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603710

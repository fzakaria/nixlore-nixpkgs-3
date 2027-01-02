From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Time::Local versions before 1.37 for Perl return a wrong epoch for a valid date after a call with an out-of-range or fractional year poisons the day count cache
Date: Sat, 02 Jan 2027 13:47:44 +0000
Message-ID: <610596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610596
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0039)

## [CVE-2026-162488](https://tracker.security.nixos.org/suggestions/by-id/103828) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162488))

**Time::Local versions before 1.37 for Perl return a wrong epoch for a valid date after a call with an out-of-range or fractional year poisons the day count cache**
Time::Local versions before 1.37 for Perl return a wrong epoch for a valid date after a call with an out-of-range or fractional year poisons the day count cache.

Time::Local computes epoch times from local and GMT time.

The number of days before each month is cached under a key that keeps only 16 bits of the month and year and drops any fraction, and the year is not range checked. A year such as 67560 or 2024.5 shares a key with 2024. If it is seen first, its day count is returned for that month of 2024 for the life of the process.

Example:

  timegm( 0, 0, 0, 1, 0, 67560 );
  timegm( 0, 0, 0, 1, 0, 2024 );  # 2069820432000, not 1704067200

An attacker who supplies the year of a date that an application converts can make later conversions of valid dates return a wrong epoch.

### References

- https://metacpan.org/release/DROLSKY/Time-Local-1.37/changes (`release-notes`)
- https://github.com/houseabsolute/Time-Local/security/advisories/GHSA-988v-rv5m-68v8 (`vendor-advisory`)
- https://github.com/houseabsolute/Time-Local/commit/d3f70bbc47c79ddb02ae77c483b9419cdb284134.patch (`patch`)

## Affected packages

- `perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl+in%3Atitle))
  - 5.42.3@master
  - 5.42.3@release-26.11
- `perlPackages.TimeLocal` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.TimeLocal+in%3Atitle))
  - 1.35@master
  - 1.35@release-26.11

## Affected package maintainers

@marcusramberg, @stigtsp, @andir, @pyrox0, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610596

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cache::FileCache versions before 2.00 for Perl allow local users to run shell commands as the cache's user via file names planted in the cache directory
Date: Wed, 23 Dec 2026 14:44:36 +0000
Message-ID: <606462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606462
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4112)

## [CVE-2026-151779](https://tracker.security.nixos.org/suggestions/by-id/97993) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151779))

**Cache::FileCache versions before 2.00 for Perl allow local users to run shell commands as the cache's user via file names planted in the cache directory**
Cache::FileCache versions before 2.00 for Perl allow local users to run shell commands as the cache's user via file names planted in the cache directory.

Cache::FileCache implements the Cache::Cache interface with entries stored as files.

get_keys() lists every file in the namespace directory tree and reads each one with a two-argument open(), so a file name ending in | runs as a shell command. purge() and size() call get_keys(), as does every set() on a Cache::SizeAwareFileCache with a max_size. By default the cache is kept in the system temporary directory, and every directory in it is created world-writable.

Any local user who can create a file in the cache tree can run commands as the account that uses the cache.

### References

- https://metacpan.org/release/RJBS/Cache-Cache-2.00/changes (`release-notes`)

## Affected packages

- `perlPackages.CacheCache` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.CacheCache+in%3Atitle))
  - 1.08@master
  - 1.08@release-26.05
  - 1.08@release-26.11
- `perl5Packages.CacheCache` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.CacheCache+in%3Atitle))
  - 1.08@master
  - 1.08@release-26.05
  - 1.08@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606462

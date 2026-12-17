From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error versions before 0.17032 for Perl allow CPU exhaustion via quadratic regex backtracking on the exception message in Error::Simple new
Date: Thu, 17 Dec 2026 12:35:52 +0000
Message-ID: <603705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603705
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4031)

## [CVE-2026-119252](https://tracker.security.nixos.org/suggestions/by-id/93934) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119252))

**Error versions before 0.17032 for Perl allow CPU exhaustion via quadratic regex backtracking on the exception message in Error::Simple new**
Error versions before 0.17032 for Perl allow CPU exhaustion via quadratic regex backtracking on the exception message in Error::Simple new.

Error provides object-oriented exception handling with try and catch blocks.

The constructor removes a trailing "at FILE line N" from the message with a regular expression that also accepts a filehandle name after the line number. A message that repeats the start of such a suffix, up to the "<" of the filehandle name, is rescanned to its end from each repeat, which takes time quadratic in the message length. The constructor runs for each Error::Simple thrown and for each plain string die inside a try block.

An attacker who can place text in an exception message can make each exception take seconds of CPU time.

### References

- http://www.openwall.com/lists/oss-security/2026/12/15/5
- https://metacpan.org/release/SHLOMIF/Error-0.17032/changes (`release-notes`)
- https://github.com/shlomif/perl-error.pm/commit/07bb5ecf3bdfbe260e2ca3a7d1c504b41f705dd7.patch (`patch`)

## Affected packages

- `perlPackages.Error` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Error+in%3Atitle))
  - 0.17030@master
  - 0.17030@release-26.05
  - 0.17030@release-26.11
- `perl5Packages.Error` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Error+in%3Atitle))
  - 0.17030@master
  - 0.17030@release-26.05
  - 0.17030@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603705

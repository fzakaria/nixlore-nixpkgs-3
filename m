From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Clone: security issues < 0.53
Date: Thu, 17 Dec 2026 09:53:01 +0000
Message-ID: <603612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603612
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3980)

## [CVE-2026-151077](https://tracker.security.nixos.org/suggestions/by-id/95426) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151077))

**Clone versions before 0.53 for Perl leave data held in threads::shared arrays shared with the clone, so writes to the clone change the original**
Clone versions before 0.53 for Perl leave data held in threads::shared arrays shared with the clone, so writes to the clone change the original.

Clone recursively copies Perl data structures.

An element of a threads::shared array, or a shared element passed to clone directly, is read through a proxy. clone does not copy the hash, array or object such an element refers to, so the clone refers to the shared original. Past the recursion limit, an element of a shared array is kept in the clone as the proxy itself, which does not keep the array alive.

Writes through the clone change the shared original in every thread. Once the shared array is freed, the clone reads and writes freed memory.

### References

- https://metacpan.org/release/ATOOMIC/Clone-0.53/changes (`release-notes`)
- https://github.com/cpan-authors/Clone/commit/adf1763e7e0489d89b94447846dcba46f7199af9.patch (`patch`)

## [CVE-2026-151078](https://tracker.security.nixos.org/suggestions/by-id/95263) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-151078))

**Clone versions before 0.53 for Perl give new data a stale clone when a tied FETCH frees data already cloned and the new data reuses its address**
Clone versions before 0.53 for Perl give new data a stale clone when a tied FETCH frees data already cloned and the new data reuses its address.

Clone recursively copies Perl data structures.

clone records each copied source by its address and holds a reference to the copy but not to the source. If perl code run during the clone, such as a tied FETCH, frees a recorded source, data allocated later at the same address is given the earlier clone.

The clone can hold another record's data, or a value of another type where the source has a hash or scalar. A FETCH that frees a container clone is still walking may also cause reads of freed memory.

### References

- https://metacpan.org/release/ATOOMIC/Clone-0.53/changes (`release-notes`)
- https://github.com/cpan-authors/Clone/commit/6c161f28dc6042f53ca70f51c9322e19d2c94bf9.patch (`patch`)
- https://github.com/cpan-authors/Clone/commit/ed7b74102f606615c73b88f53c90f466caa839d0.patch (`patch`)

## [CVE-2026-154483](https://tracker.security.nixos.org/suggestions/by-id/95926) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154483))

**Clone versions before 0.53 for Perl read freed memory when a tied FETCH run during the clone unties the variable being cloned**
Clone versions before 0.53 for Perl read freed memory when a tied FETCH run during the clone unties the variable being cloned.

Clone recursively copies Perl data structures.

To copy a tied variable, clone clones its tie object and then goes on reading the variable's tie magic. Cloning the tie object can run perl code, such as the FETCH of a tied scalar it refers to. If that code unties the variable, perl frees the magic and clone reads freed memory, which can crash the process.

### References

- https://metacpan.org/release/ATOOMIC/Clone-0.53/changes (`release-notes`)
- https://github.com/cpan-authors/Clone/commit/0909f37bdc27891dee80a72cd0d0ddd66892d338.patch (`patch`)

## Affected packages

- `perlPackages.Clone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Clone+in%3Atitle))
  - 0.46@master
  - 0.46@release-26.05
  - 0.46@release-26.11
- `perl5Packages.Clone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Clone+in%3Atitle))
  - 0.46@master
  - 0.46@release-26.05
  - 0.46@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603612

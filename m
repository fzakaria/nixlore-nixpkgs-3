From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection into the proxy CONNECT request via the host name in make_socket
Date: Wed, 23 Dec 2026 14:43:56 +0000
Message-ID: <606451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606451
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4103)

## [CVE-2026-92292](https://tracker.security.nixos.org/suggestions/by-id/97639) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-92292))

**Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection into the proxy CONNECT request via the host name in make_socket**
Net::SSLeay::Handle versions before 2.00 for Perl allow CRLF injection into the proxy CONNECT request via the host name in make_socket.

When a proxy is configured with $Net::SSLeay::proxyhost, make_socket interpolates the host name into the CONNECT request line without rejecting carriage return or line feed characters.

An attacker who controls the host name can make the proxy connect to arbitrary hosts and ports and send arbitrary data to them.

### References

- http://www.openwall.com/lists/oss-security/2026/12/19/2
- https://metacpan.org/release/CHRISN/Net-SSLeay-2.00/changes (`release-notes`)
- https://metacpan.org/release/CHRISN/Net-SSLeay-1.96/source/lib/Net/SSLeay/Handle.pm#L217-240
- https://github.com/radiator-software/p5-net-ssleay/commit/5d8ff3ea379816e86f2cd8995cf6401473aed50f.patch (`patch`)
- https://github.com/radiator-software/p5-net-ssleay/commit/5f0493a3cbb0f37af5a9a47403b18d061661d7c4.patch (`patch`)

## Affected packages

- `perlPackages.NetSSLeay` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.NetSSLeay+in%3Atitle))
  - 1.92@master
  - 1.92@release-26.05
  - 1.92@release-26.11
- `perl5Packages.NetSSLeay` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.NetSSLeay+in%3Atitle))
  - 1.92@master
  - 1.92@release-26.05
  - 1.92@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606451

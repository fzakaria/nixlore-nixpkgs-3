From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Net::Cmd versions before 3.16 for Perl buffer server responses of any size in memory
Date: Sat, 02 Jan 2027 13:49:52 +0000
Message-ID: <610609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610609
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0051)

## [CVE-2026-93469](https://tracker.security.nixos.org/suggestions/by-id/104035) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-93469))

**Net::Cmd versions before 3.16 for Perl buffer server responses of any size in memory**
Net::Cmd versions before 3.16 for Perl buffer server responses of any size in memory.

getline collects data until a line ending arrives, response keeps every line of a multiline reply, and read_until_dot keeps every line up to the terminating dot when called without a filehandle. None of them has a size limit. The timeout only measures inactivity, so it does not stop a server that keeps sending.

A malicious server can exhaust the memory of a client built on Net::Cmd, such as Net::SMTP, Net::FTP, Net::POP3 or Net::NNTP.

### References

- https://metacpan.org/release/SHAY/libnet-3.16/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/3b6f054bfee28c62983e0069eb32f7775ab7df19.patch (`patch`)
- https://github.com/steve-m-hay/perl-libnet/commit/a6caebda645065b2135fcb7e35f7e7f00489b0eb.patch (`patch`)

## Affected packages

- `perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl+in%3Atitle))
  - 5.42.3@master
  - 5.42.3@release-26.11

## Affected package maintainers

@marcusramberg, @stigtsp, @andir, @pyrox0, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610609

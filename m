From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.libnet: security issues < 3.19
Date: Sat, 02 Jan 2027 12:50:22 +0000
Message-ID: <610536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610536
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0007)

## [CVE-2026-160808](https://tracker.security.nixos.org/suggestions/by-id/103829) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160808))

**Net::FTP versions from 1.28 before 3.19 for Perl accept plaintext replies sent before the TLS handshake as TLS replies in starttls**
Net::FTP versions from 1.28 before 3.19 for Perl accept plaintext replies sent before the TLS handshake as TLS replies in starttls.

starttls does not discard replies received before the handshake, so later commands take them as their own. It also ignores a failure to turn on encryption for data connections.

A network attacker can append an error line to the server's plaintext reply to AUTH TLS. starttls then returns true but leaves data connections unencrypted, and login can return true without sending the password.

### References

- https://metacpan.org/release/SHAY/libnet-3.19/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/73c12a844d33d58feb61bde9aa92bd879376e6ce.patch (`patch`)

## [CVE-2026-160809](https://tracker.security.nixos.org/suggestions/by-id/103864) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160809))

**Net::NNTP versions from 3.03 before 3.19 for Perl continue in plaintext after a failed TLS handshake in new**
Net::NNTP versions from 3.03 before 3.19 for Perl continue in plaintext after a failed TLS handshake in new.

With the SSL option, new connects to the server and then starts TLS. If the handshake fails on the last host tried, new keeps the open socket and returns an unencrypted connection instead of an error. authinfo then sends the user name and password in plaintext.

A network attacker can make the handshake fail and answer in place of the server to obtain the credentials and to read or modify articles.

### References

- https://metacpan.org/release/SHAY/libnet-3.19/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/d8aee46c020b5fb497b07f437ad819a775033443.patch (`patch`)

## [CVE-2026-160810](https://tracker.security.nixos.org/suggestions/by-id/104044) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160810))

**Net::SMTP versions before 3.19 for Perl allow ESMTP parameter injection via an envelope address containing >**
Net::SMTP versions before 3.19 for Perl allow ESMTP parameter injection via an envelope address containing >.

Methods such as mail and recipient put the address in angle brackets without checking it for >. The server reads whatever follows that character as ESMTP parameters. No line break is needed.

Example:

  $smtp->mail('user@example.org> AUTH=<admin@example.org');
  # MAIL FROM:<user@example.org> AUTH=<admin@example.org>

An attacker who supplies a sender or recipient address can set parameters that the application did not, such as AUTH to name another submitter or NOTIFY to suppress bounce messages.

### References

- https://metacpan.org/release/SHAY/libnet-3.19/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/95901cad53bd9e9812f9ebefa0802b00a0ab87c8.patch (`patch`)

## [CVE-2026-161207](https://tracker.security.nixos.org/suggestions/by-id/104119) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-161207))

**Net::Config versions from 1.0607 before 3.19 for Perl run the user's .libnetrc file as Perl code in a set-gid process**
Net::Config versions from 1.0607 before 3.19 for Perl run the user's .libnetrc file as Perl code in a set-gid process.

When loaded, Net::Config runs .libnetrc from the home directory of the user. It skips the file if the real and effective user IDs differ, but does not compare the group IDs.

A local user can run arbitrary code with the group privileges of a set-gid Perl program that loads Net::Config, directly or through a module such as Net::FTP or Net::SMTP.

### References

- https://metacpan.org/release/SHAY/libnet-3.19/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/886d11f7907a787af00d2b6b0fc2dfc2ff29467c.patch (`patch`)

## [CVE-2026-140091](https://tracker.security.nixos.org/suggestions/by-id/104261) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140091))

**Net::FTP versions before 3.18 for Perl accept an active mode data connection from any peer**
Net::FTP versions before 3.18 for Perl accept an active mode data connection from any peer.

In active mode the client listens on a port and uses the first connection that arrives for the transfer. It does not check that the connection comes from the FTP server.

A local user, or a remote host that can reach the port, can connect before the server does. They can then supply the contents of a downloaded file or receive an uploaded one.

Passive mode, the default since libnet 1.21, is not affected.

### References

- https://metacpan.org/release/SHAY/libnet-3.18/changes (`release-notes`)
- https://github.com/steve-m-hay/perl-libnet/commit/bf71d9dbde01d489549d2a9cf679bfda71fe596e.patch (`patch`)

## Affected packages

- `perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl+in%3Atitle))
  - 5.42.3@master
  - 5.42.3@release-26.11
- `perlPackages.libnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.libnet+in%3Atitle))
  - 3.16@master
  - 3.16@release-26.11
- `perl5Packages.libnet` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.libnet+in%3Atitle))
  - 3.16@master
  - 3.16@release-26.11

## Affected package maintainers

@marcusramberg, @stigtsp, @andir, @pyrox0, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610536

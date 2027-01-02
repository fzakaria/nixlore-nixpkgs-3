From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Mojolicious: security issues < 9.55
Date: Sat, 02 Jan 2027 14:02:24 +0000
Message-ID: <610632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610632
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0072)

## [CVE-2026-146563](https://tracker.security.nixos.org/suggestions/by-id/102127) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146563))

**Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via large documents matched against :nth-child, :has and sibling selectors**
Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via large documents matched against :nth-child, :has and sibling selectors.

Mojo::DOM is an HTML and XML DOM parser with CSS selectors.

For selectors that depend on the position of an element, the list of its siblings is built again for every candidate. For ":has" the descendants of every candidate are searched, and in nested elements these overlap. Both take time quadratic in the number of elements.

An application that uses such a selector on HTML from an untrusted source can be blocked for seconds by a small document.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.55/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/9a3c3808a86c5affb490d1388f89880249b2343c.patch (`patch`)
- https://github.com/mojolicious/mojo/commit/edf6b57c3776d4e2fb54564e91d404c2acf3ada5.patch (`patch`)

## [CVE-2026-160284](https://tracker.security.nixos.org/suggestions/by-id/102215) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160284))

**Mojo::DOM versions before 9.53 for Perl allow CPU exhaustion via HTML with many unterminated comments or processing instructions**
Mojo::DOM versions before 9.53 for Perl allow CPU exhaustion via HTML with many unterminated comments or processing instructions.

Mojo::DOM is an HTML and XML DOM parser with CSS selectors.

For each "<!--" or "<?" the parser searches the rest of the document for the end of the token. When there is none it treats the "<" as text and repeats the search at the next one, in time quadratic in their number.

An attacker who supplies HTML to an application that parses it can block the process for seconds with a document of a few tens of kilobytes.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.53/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/7ed67420a47db5da7f1c363a6205ebfab35f6d06.patch (`patch`)

## [CVE-2026-146560](https://tracker.security.nixos.org/suggestions/by-id/102223) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146560))

**Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via deeply nested block elements**
Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via deeply nested block elements.

Mojo::DOM is an HTML and XML DOM parser with CSS selectors.

A start tag of a block element such as div closes an open p element. To find one, the parser checks every ancestor of the current element, so parsing takes time quadratic in the nesting depth.

An attacker who supplies HTML to an application that parses it can block the process for seconds with a document of less than 100 kilobytes.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.55/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/edf6b57c3776d4e2fb54564e91d404c2acf3ada5.patch (`patch`)

## [CVE-2026-136273](https://tracker.security.nixos.org/suggestions/by-id/102234) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136273))

**Mojo::UserAgent versions before 9.54 for Perl accept truncated responses as complete when the connection is closed early**
Mojo::UserAgent versions before 9.54 for Perl accept truncated responses as complete when the connection is closed early.

Mojo::UserAgent is a non-blocking HTTP and WebSocket user agent.

A closed connection is only reported as an error if no status line has been received. A response cut short in the headers or the body is returned without an error, even if it is shorter than its Content-Length or its last chunk is missing.

An attacker who can interrupt the connection, including one protected by TLS, can make an application use partial data as if it were complete.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.54/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/e6d5a54f0eb7209b8895eb135f6428a0c21d85de.patch (`patch`)

## [CVE-2026-146559](https://tracker.security.nixos.org/suggestions/by-id/102303) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146559))

**Mojo::DOM versions from 9.51 before 9.55 for Perl allow CPU exhaustion via script, style, title and textarea elements in deeply nested HTML**
Mojo::DOM versions from 9.51 before 9.55 for Perl allow CPU exhaustion via script, style, title and textarea elements in deeply nested HTML.

Mojo::DOM is an HTML and XML DOM parser with CSS selectors.

For each of these start tags the parser checks the ancestors of the element for svg and math elements. With many such tags inside deeply nested elements, parsing takes time quadratic in the size of the document.

An attacker who supplies HTML to an application that parses it can block the process for seconds with a document of a few tens of kilobytes.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.55/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/edf6b57c3776d4e2fb54564e91d404c2acf3ada5.patch (`patch`)

## [CVE-2026-146562](https://tracker.security.nixos.org/suggestions/by-id/102134) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146562))

**Mojo::Content::MultiPart versions before 9.55 for Perl allow memory exhaustion via multipart bodies with many small parts**
Mojo::Content::MultiPart versions before 9.55 for Perl allow memory exhaustion via multipart bodies with many small parts.

Mojo::Content::MultiPart parses HTTP multipart content.

An object is created and kept for each part, with no limit on their number. A body of many empty parts uses several times the memory of a body of the same size with one part.

A remote client can use large amounts of memory in a server with a request below the default max_message_size, before it is routed.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.55/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/edf6b57c3776d4e2fb54564e91d404c2acf3ada5.patch (`patch`)

## [CVE-2026-146564](https://tracker.security.nixos.org/suggestions/by-id/101957) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146564))

**Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via list items and table cells in deeply nested HTML**
Mojo::DOM versions before 9.55 for Perl allow CPU exhaustion via list items and table cells in deeply nested HTML.

Mojo::DOM is an HTML and XML DOM parser with CSS selectors.

Start tags such as li, dd, td and tr close an open element of the same kind. The search for it checks every ancestor up to the enclosing list or table, or to the root if there is none, so parsing takes time quadratic in the size of the document.

An attacker who supplies HTML to an application that parses it can block the process for seconds with a document of a few tens of kilobytes.

### References

- https://metacpan.org/release/SRI/Mojolicious-9.55/changes (`release-notes`)
- https://github.com/mojolicious/mojo/commit/edf6b57c3776d4e2fb54564e91d404c2acf3ada5.patch (`patch`)

## Affected packages

- `perlPackages.Mojolicious` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.Mojolicious+in%3Atitle))
  - 9.53@master
  - 9.53@release-26.11
- `perl5Packages.Mojolicious` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.Mojolicious+in%3Atitle))
  - 9.53@master
  - 9.53@release-26.11

## Affected package maintainers

@stigtsp, @thoughtpolice, @marcusramberg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610632

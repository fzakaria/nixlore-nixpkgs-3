From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please upgrade curl to version 7.58.0 or apply patches to fix security vulnerabilities (CVE-2018-1000005 and CVE-2018-1000007)
Date: Wed, 24 Jan 2018 10:53:52 +0000
Message-ID: <34220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34220
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @grahamc

I am posting this here, but maybe it should go on https://github.com/NixOS/security/issues ?

## Issue description

Many packages, among which Nix itself, depend on `libcurl`.

Today the curl project announced 2 security vulnerabilities (CVE-2018-1000005 and CVE-2018-1000007) in `libcurl` that have been fixed in version `7.28.0`; patches are also available.

curl packages currently available in Nix:
```
nix-env -qaPs '.*curl.*'
--S  nixos.curlFull                     curl-7.57.0
--S  unstable.curlFull                  curl-7.57.0
--S  unstable.curl                      curl-7.57.0
-PS  nixos.curl                         curl-7.57.0
```
### Steps to reproduce

N/A

## Technical details

### Curl vulnerabilities

HTTP authentication leak in redirects
=====================================

Project curl Security Advisory, January 24th 2018 -
[Permalink](https://curl.haxx.se/docs/adv_2018-b3bf.html)

VULNERABILITY
-------------

libcurl might leak authentication data to third parties.

When asked to send custom headers in its HTTP requests, libcurl will send that
set of headers first to the host in the initial URL but also, if asked to
follow redirects and a 30X HTTP response code is returned, to the host
mentioned in URL in the `Location:` response header value.

Sending the same set of headers to subsequest hosts is in particular a problem
for applications that pass on custom `Authorization:` headers, as this header
often contains privacy sensitive information or data that could allow others
to impersonate the libcurl-using client's request.

We are not aware of any exploit of this flaw.

INFO
----

This bug has existed since before curl 6.0. It existed in the first commit we
have recorded in the project.

The Common Vulnerabilities and Exposures (CVE) project has assigned the name
CVE-2018-1000007 to this issue.

AFFECTED VERSIONS
-----------------

- Affected versions: libcurl 7.1 to and including 7.57.0
- Not affected versions: libcurl >= 7.58.0

libcurl is used by many applications, but not always advertised as such.

THE SOLUTION
------------

In libcurl version 7.58.0, custom `Authorization:` headers will be limited the
same way other such headers is controlled within libcurl: they will only be
sent to the host used in the original URL unless libcurl is told that it is ok
to pass on to others using the `CURLOPT_UNRESTRICTED_AUTH` option.

**NOTE**: this solution creates a slight change in behavior. Users who
actually want to pass on the header to other hosts now need to give curl that
specific permission. You do this with
[--location-trusted](https://curl.haxx.se/docs/manpage.html#--location-trusted)
with the curl command line tool.

A [patch for
CVE-2018-1000007](https://github.com/curl/curl/commit/af32cd3859336ab.patch)
is available.

RECOMMENDATIONS
---------------

We suggest you take one of the following actions immediately, in order of
preference:

 A - Upgrade curl to version 7.58.0

 B - Apply the patch to your version and rebuild

 C - Do not enable CURLOPT_FOLLOWLOCATION if you pass on custom Authorization
     headers

TIME LINE
---------

It was reported to the curl project on January 18, 2018

We contacted distros@openwall on January 19.

curl 7.58.0 was released on January 24 2018, coordinated with the publication
of this advisory.

CREDITS
-------

Reported by Craig de Stigter. Patch by Daniel Stenberg.

Thanks a lot!

--

HTTP/2 trailer out-of-bounds read
=================================

Project curl Security Advisory, January 24th 2018 -
[Permalink](https://curl.haxx.se/docs/adv_2018-824a.html)

VULNERABILITY
-------------

libcurl contains an out bounds read in code handling HTTP/2 trailers.

It was [reported](https://github.com/curl/curl/pull/2231) that reading an
HTTP/2 trailer could mess up future trailers since the stored size was one
byte less than required.

The problem is that the code that creates HTTP/1-like headers from the HTTP/2
trailer data once appended a string like `":"` to the target buffer, while
this was recently changed to `": "` (a space was added after the colon) but
the associated math wasn't updated correspondingly.

When accessed, the data is read out of bounds and causes either a crash or
that the (too large) data gets passed to the libcurl callback. This might lead
to a denial-of-service situation or an information disclosure if someone has a
service that echoes back or uses the trailers for something.

We are not aware of any exploit of this flaw.

INFO
----

This bug was introduced in commit
[0761a51ee0551ad9e5](https://github.com/curl/curl/commit/0761a51ee0551ad9e5),
May 11 2016.

The Common Vulnerabilities and Exposures (CVE) project has assigned the name
CVE-2018-1000005 to this issue.

AFFECTED VERSIONS
-----------------

- Affected versions: libcurl 7.49.0 to and including 7.57.0
- Not affected versions: libcurl < 7.49.0 and >= 7.58.0

libcurl is used by many applications, but not always advertised as such.

THE SOLUTION
------------

In libcurl version 7.58.0, the allocation size is corrected.

A [patch for
CVE-2018-1000005](https://github.com/curl/curl/commit/fa3dbb9a147488a294.patch)
is available.

RECOMMENDATIONS
---------------

We suggest you take one of the following actions immediately, in order of
preference:

 A - Upgrade curl to version 7.58.0

 B - Apply the patch to your version and rebuild

TIME LINE
---------

It was publicly [reported to the curl
project](https://github.com/curl/curl/issues/2231) on January 10, 2018.

The security impact was realized and assessed on January 11. The fix was
merged publicly in git on the same day, not mentioning the security impact.

We contacted distros@openwall on January 17.

curl 7.58.0 was released on January 24 2018, coordinated with the publication
of this advisory.

CREDITS
-------

Reported and patched by Zhouyihai Ding. Researched by Ray Satiro.

Thanks a lot!

### Nix information
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 17.09.2754.66b4de79e38 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2826.5141f28405e"`
 - channels(user): `"unstable-18.03pre125190.2f6b88551ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34220

From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.starlette: security issues < 1.11.2
Date: Wed, 23 Dec 2026 14:42:15 +0000
Message-ID: <606447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606447
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4100)

## [CVE-2026-152758](https://tracker.security.nixos.org/suggestions/by-id/97720) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152758))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**starlette: StaticFiles serves NTFS Alternate Data Streams on Windows**
### Summary

On Windows NTFS volumes, `StaticFiles` accepted colons (`:`) in request paths, allowing clients to request NTFS Alternate Data Streams attached to files in a served directory (such as `/<file>:Zone.Identifier`).

### Impact

Unauthenticated clients could read hidden NTFS alternate data streams attached to published static files, such as `Zone.Identifier` metadata left by Windows browsers ([CWE-200](https://cwe.mitre.org/data/definitions/200.html)).

You are only affected if all of the following are true:

- The application runs on Windows and serves files from an NTFS volume via `StaticFiles`
- A served file has a named alternate data stream attached to it

POSIX systems (Linux and macOS) and applications not using `StaticFiles` are not affected.

### Mitigation

Upgrade to Starlette `1.11.2` or later, which rejects request paths containing `:` in `StaticFiles` on Windows.

### References

- https://cwe.mitre.org/data/definitions/200.html
- https://github.com/Kludex/starlette/security/advisories/GHSA-x93w-7jmp-whwp (`vendor-advisory`)

## [CVE-2026-155940](https://tracker.security.nixos.org/suggestions/by-id/97194) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155940))

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**starlette: Route matcher accepts trailing newline in request paths**
### Summary

Starlette's router accepted request paths with a trailing newline (`%0A`), allowing a request such as `/admin%0A` to match the `/admin` route.

### Impact

Applications relying on an upstream reverse proxy, API gateway, ingress controller, or middleware to enforce exact path-based access controls can have those rules bypassed when the front layer forwards `/admin%0A` and Starlette dispatches it to `/admin` ([CWE-436](https://cwe.mitre.org/data/definitions/436.html)). Frameworks built on Starlette, such as FastAPI, are also affected.

Applications that enforce authorization on endpoints or route dependencies rather than exact path matching are not affected.

### Mitigation

Upgrade to Starlette `1.11.1` or later. As defense in depth, do not rely solely on exact path-string comparisons in proxies or middleware for authorization.

### References

- https://cwe.mitre.org/data/definitions/436.html
- https://github.com/Kludex/starlette/security/advisories/GHSA-r9ph-x68w-rx5r (`vendor-advisory`)

## [CVE-2026-156195](https://tracker.security.nixos.org/suggestions/by-id/97600) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156195))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**starlette: Denial of Service via polynomial regex backtracking in compound route segments**
### Summary

Routes that define multiple parameters in a single path segment (such as `/date/{year}-{month}-{day}` or `/files/{page}.{lang}.html`) or consecutive `path` parameters allowed polynomial regex backtracking on crafted non-matching request paths.

### Impact

An unauthenticated attacker sending a short non-matching URL to an application exposing a compound-parameter route could consume excessive CPU synchronously on the event loop and stall the worker ([CWE-1333](https://cwe.mitre.org/data/definitions/1333.html), [CWE-400](https://cwe.mitre.org/data/definitions/400.html)). Frameworks built on Starlette, such as FastAPI, are also affected when defining such routes.

Applications whose routes have at most one parameter per path segment (such as `/users/{user_id}` or `/items/{id:int}`) are not affected.

### Mitigation

Upgrade to Starlette `1.11.2` or later, which prevents subsequent parameters in the same segment from matching their preceding separator.

### References

- https://cwe.mitre.org/data/definitions/400.html
- https://cwe.mitre.org/data/definitions/1333.html
- https://github.com/Kludex/starlette/security/advisories/GHSA-c375-xmjr-3hg8 (`vendor-advisory`)

## [CVE-2026-155725](https://tracker.security.nixos.org/suggestions/by-id/97361) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155725))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**starlette: Denial of Service via client-chosen multipart charset decoding**
### Summary

`MultiPartParser` read the `charset` parameter from a `multipart/form-data` request's `Content-Type` header and passed it to Python's `codecs` registry to decode field names, filenames, and text field values. Because any registered Python codec was accepted - including `punycode`, whose decoder runs in quadratic time (`O(n^2)`) - a single unauthenticated multipart request well within default limits could block the worker's event loop for seconds to minutes.

### Details

In `starlette/formparsers.py`, `MultiPartParser.parse()` extracted `charset` from `Content-Type: multipart/form-data; ...` and decoded every field name, filename, and text field synchronously inside the parser callbacks using that client-supplied codec:

1. **Quadratic CPU blocking:** Selecting `charset=punycode` with a single text field (such as repeated `9` bytes) triggers quadratic big-integer work in CPython's `encodings.punycode` decoder synchronously on the ASGI event loop. A ~200 KB field takes several seconds (compared to ~1 ms with `utf-8`), and a field near the default 1 MiB `max_part_size` can stall the worker for minutes.
2. **Unbounded codec-cache growth:** Calling `codecs.lookup()` on unique unknown `charset` values permanently adds negative entries to CPython's `encodings._cache`, bypassing body and form limits.

Under [RFC 7578](https://www.rfc-editor.org/rfc/rfc7578), `Content-Type: multipart/form-data` defines only the `boundary` parameter and does not define a top-level `charset` parameter.

### Impact

Denial of service ([CWE-407](https://cwe.mitre.org/data/definitions/407.html), [CWE-400](https://cwe.mitre.org/data/definitions/400.html)). Any application calling `request.form()` - including frameworks built on Starlette, such as FastAPI (`Form`, `File`, `UploadFile`) - is affected in its default configuration, even when `RequestBodyLimitMiddleware` or reverse-proxy body limits (e.g. 1 MiB) are configured. Because `request.form()` dispatches on the client's `Content-Type`, endpoints written for `application/x-www-form-urlencoded` forms are also reachable by sending `multipart/form-data`.

Applications that do not call `request.form()` (such as JSON-only APIs) are not affected.

### Mitigation

Upgrade to Starlette `1.11.0` or later, which ignores the top-level `Content-Type` `charset` parameter on `multipart/form-data` requests and decodes field names, filenames, and text fields as UTF-8 (with `latin-1` fallback for non-UTF-8 bytes), matching RFC 7578 and other web frameworks.

If upgrading is not immediately possible, reject `multipart/form-data` requests whose `Content-Type` header includes a `charset` parameter in middleware or at your reverse proxy.

### References

- https://www.rfc-editor.org/rfc/rfc7578
- https://cwe.mitre.org/data/definitions/400.html
- https://cwe.mitre.org/data/definitions/407.html
- https://github.com/Kludex/starlette/security/advisories/GHSA-g2cf-gvmv-xqv6 (`vendor-advisory`)

## Affected packages

- `python313Packages.starlette` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.starlette+in%3Atitle))
  - 1.7.0@master
  - 1.1.0@release-26.05
  - 1.7.0@release-26.11
- `python314Packages.starlette` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.starlette+in%3Atitle))
  - 1.7.0@master
  - 1.1.0@release-26.05
  - 1.7.0@release-26.11

## Affected package maintainers

@booxter, @wd15

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606447

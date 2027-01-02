From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.JSONPP: security issues < 4.19
Date: Sat, 02 Jan 2027 12:58:49 +0000
Message-ID: <610539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610539
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0008)

## [CVE-2026-160812](https://tracker.security.nixos.org/suggestions/by-id/103857) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160812))

**JSON::PP versions from 4.08 before 4.19 for Perl drop the digit 0 written as \u0030 from strings and object keys in decode**
JSON::PP versions from 4.08 before 4.19 for Perl drop the digit 0 written as \u0030 from strings and object keys in decode.

decode appends the character for a \uXXXX escape only if that character is true in Perl. "0" is false, so \u0030 is skipped without an error. `["1\u0030"]` decodes to "1" instead of "10", and `{"role":"user","role\u0030":"admin"}` to the single key role with the value admin.

An attacker can craft JSON that passes a check made with another decoder and yields different values or keys when JSON::PP decodes it.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/8aa3aa37c845da87a62d09bcaa016ae3441ce613.patch (`patch`)

## [CVE-2026-118863](https://tracker.security.nixos.org/suggestions/by-id/103899) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118863))

**JSON::PP versions from 4.07 before 4.19 for Perl allow quadratic CPU use on non-ASCII text in decode and incr_parse**
JSON::PP versions from 4.07 before 4.19 for Perl allow quadratic CPU use on non-ASCII text in decode and incr_parse.

For every non-ASCII character in a string, decode copies the rest of the input to check that the character is valid UTF-8. With utf8 disabled, incr_parse converts the whole remaining buffer to and from UTF-8 for each value it returns. In both cases, doubling the input quadruples the work.

incr_parse is affected from version 4.07, and decode and decode_json from version 4.08.

An attacker can tie up the process for seconds of CPU time with less than a megabyte of non-ASCII JSON.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/0e03070ad3de39e92b4ed51c3c956564105b5a51.patch (`patch`)
- https://github.com/makamaka/JSON-PP/commit/5643798abf28a31684eecb5be0730eaba83a2564.patch (`patch`)

## [CVE-2026-118860](https://tracker.security.nixos.org/suggestions/by-id/103905) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118860))

**JSON::PP versions from 3.99_01 before 4.19 for Perl let input chunking change the decoded value of top-level numbers in incr_parse**
JSON::PP versions from 3.99_01 before 4.19 for Perl let input chunking change the decoded value of top-level numbers in incr_parse.

allow_nonref is enabled by default and incr_parse inherits it. A top-level number has no closing delimiter, and the incremental parser returns it as soon as the buffered input ends. The bytes 12 decode as one value when read together, but as 1 and then 2 when split across two reads.

A peer that can influence read boundaries can change how many values a stream consumer decodes and what they are.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/9ff25d5b9aef56b42299c746c623b05b8952ab80.patch (`patch`)

## [CVE-2026-118862](https://tracker.security.nixos.org/suggestions/by-id/104071) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118862))

**JSON::PP versions from 3.99_01 before 4.19 for Perl allow memory exhaustion via nested tagged values under allow_tags in decode**
JSON::PP versions from 3.99_01 before 4.19 for Perl allow memory exhaustion via nested tagged values under allow_tags in decode.

With allow_tags, "(" starts a tagged value. Its tag and value are decoded recursively, and each can start another tagged value. Unlike arrays and objects, this nesting is not counted against max_depth.

An attacker can exhaust process memory with a run of "(" bytes, each costing more than 1 KB, regardless of max_depth.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/dc8463bbc64bafa894be3776df9eb9a5455f6695.patch (`patch`)
- https://github.com/makamaka/JSON-PP/commit/f7e48c4493599cd035afee38ef2909130e3accd1.patch (`patch`)

## [CVE-2026-118864](https://tracker.security.nixos.org/suggestions/by-id/104072) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118864))

**JSON::PP versions from 2.91_01 before 4.19 for Perl allow memory exhaustion by buffering input past max_size after a NUL byte in incr_parse**
JSON::PP versions from 2.91_01 before 4.19 for Perl allow memory exhaustion by buffering input past max_size after a NUL byte in incr_parse.

incr_parse appends each chunk to its buffer and compares max_size with how far the parser has progressed, not with the buffer length. A NUL byte inside an array or object stops the parser without an error, so the input after it is buffered but does not count towards max_size.

A peer streaming data to an incr_parse consumer can exhaust process memory regardless of max_size.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/5c2484e8b3dde12537e43104075f8d887413e953.patch (`patch`)
- https://github.com/makamaka/JSON-PP/commit/75ae69ab463315708360403fb2108fe6e9239758.patch (`patch`)

## [CVE-2026-118861](https://tracker.security.nixos.org/suggestions/by-id/104084) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118861))

**JSON::PP versions before 4.19 for Perl allow memory exhaustion by encoding exponent notation as full decimal digits under allow_bignum**
JSON::PP versions before 4.19 for Perl allow memory exhaustion by encoding exponent notation as full decimal digits under allow_bignum.

With allow_bignum, a JSON number with a fraction or exponent decodes to a Math::BigFloat, which stores the exponent separately and so decodes cheaply. encode writes it in plain decimal form with one digit per unit of exponent. Nothing bounds the exponent, so the 12-byte text [1e10000000] encodes to 10 MB.

Untrusted JSON decoded with allow_bignum and encoded again can exhaust memory.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/855fa25d7d80a393c5d9b07be23db2c772d8e306.patch (`patch`)

## [CVE-2026-160813](https://tracker.security.nixos.org/suggestions/by-id/104200) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-160813))

**JSON::PP versions from 3.99_01 before 4.19 for Perl allow JSON injection via unencoded FREEZE return values under allow_tags in encode**
JSON::PP versions from 3.99_01 before 4.19 for Perl allow JSON injection via unencoded FREEZE return values under allow_tags in encode.

With allow_tags, encode calls an object's FREEZE method and writes the returned values as the array of a tagged value. They are joined into the output as they are instead of being encoded as JSON, so a string such as `0],"role":["admin"` closes the array and adds a key to the enclosing object.

An attacker who controls a string returned by FREEZE can add or overwrite keys in the encoded JSON. If the output is decoded with allow_tags, they can also have THAW called with chosen arguments on any loaded class that defines it.

### References

- https://metacpan.org/release/ISHIGAKI/JSON-PP-4.19/changes (`release-notes`)
- https://github.com/makamaka/JSON-PP/commit/76ffa0b1f5237e57433ee05a0ff8576434b1bf2c.patch (`patch`)

## Affected packages

- `perl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl+in%3Atitle))
  - 5.42.3@master
  - 5.42.3@release-26.11
- `perlPackages.JSONPP` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.JSONPP+in%3Atitle))
  - 4.16@master
  - 4.16@release-26.11

## Affected package maintainers

@marcusramberg, @stigtsp, @andir, @pyrox0, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610539

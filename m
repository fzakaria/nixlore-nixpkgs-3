From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: 1.12.6 -> 1.12.8
Date: Thu, 17 Dec 2026 01:01:46 +0000
Message-ID: <603468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603468
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217010146.nJk8yFVh58Jg7IDPieJrD00EppTFHQnaLZwX0Y1RWfA@z>

Bump angie from 1.12.6 to 1.12.8, changing only the `version` and the source `hash` in `pkgs/servers/http/angie/default.nix`; 1.12.8 is a bugfix release and carries the security fixes from 1.12.7.

Upstream release notes are at https://en.angie.software/news/releases/angie-1-12-8/ and the release tag is https://github.com/webserver-llc/angie/releases/tag/Angie-1.12.8. The 1.12.7 release, which this bump also brings in, is at https://en.angie.software/news/releases/angie-1-12-7/ and https://github.com/webserver-llc/angie/releases/tag/Angie-1.12.7.

> Security: processing of a specially crafted file by the MP4 module could result in a buffer overflow, allowing an attacker to corrupt worker process memory (CVE-2026-141138); the fix was ported from nginx 1.31.11.

> Security: when proxying over FastCGI, SCGI, or uwsgi with the "underscores_in_headers" directive enabled, a request containing two headers whose names differed only in a hyphen versus an underscore (for example, "X-Foo" and "X_Foo") could result in a buffer overflow, allowing an attacker to corrupt worker process memory (CVE-2026-141132); the fix was ported from nginx 1.31.11.

###### Test results

- `nix build .#angie` succeeded on x86_64-linux and `./result/bin/angie -v` reports `Angie/1.12.8`
- all three `passthru.tests` passed, 42 `must succeed` and 3 `must fail` steps, 0 failures: `angie.passthru.tests.basic`, `angie.passthru.tests.http3` and `angie.passthru.tests.angie-api`, the last asserting `.angie.version` is `1.12.8`
- test script times 14.66 s, 7.51 s and 8.72 s
- `angie-api` was run with the `stale_dns_cache` gixy skip from the separate nixos/angie-api PR applied (see Notes)

###### Notes

- both patches inherited from `pkgs/servers/http/nginx/generic.nix` still apply, at the same offsets as 1.12.6 and 1.12.7
- a backport to release-26.11 is wanted, since this carries the 1.12.7 security fixes and release-26.11 is still on 1.12.5
- `angie.passthru.tests.angie-api` fails to build on current master: gixy 0.13.1 reports `stale_dns_cache` on the test's own `upstream backend-http` hostname in `nixos/tests/angie-api.nix`, unchanged by this bump. The separate nixos/angie-api gixy skip PR adds that skip and the test then passes
- #558139 inserts a line directly above `version`, so whichever of the two merges second needs a one-line rebase

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: Hermes Agent (deepseek-v4.1-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603468
base-commit: 8425fdd0768cc057edde01b52297ec1f5af600fd

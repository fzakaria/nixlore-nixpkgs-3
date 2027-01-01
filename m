From: "init0-lux" <init0-lux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] prefetch-npm-deps: retry interrupted response body reads
Date: Fri, 01 Jan 2027 23:11:00 +0000
Message-ID: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101231100.hWX1kJkFdWMwOtIifC_2X2VclSzq6bve8qSlSE5DBsM@z>

## Summary

Fix interrupted HTTP response body downloads in `prefetch-npm-deps`.

When a connection resets during `read_to_end`, isahc's transport error is wrapped in a `std::io::Error`. The existing retry logic only checks for direct `isahc::Error` values, causing transient download failures to terminate immediately.

The change checks both direct and wrapped isahc errors using the existing network and timeout classification. Each retry starts with a fresh buffer, so partial response data is discarded. Unrelated I/O errors and permanent HTTP failures remain non-retryable.

Resolves #608320

Thanks to @Diffumist for the reproducer.

## Testing

Verified on x86_64-linux using a local HTTP/1.1 server.

| Scenario | Before | After |
| --- | --- | --- |
| Connection reset during body read | 1 GET, failure | 2 GETs, success |
| Clean download | 1 GET, success | 1 GET, success |
| HTTP 404 | 1 GET, failure | 1 GET, failure |

The recovered download produced the same hash as the clean download.

- [x] `cargo test --locked` — 7 tests passed
- [x] `nix-build -A prefetch-npm-deps` — passed
- [x] Tested the locally built and Nix-packaged binaries
- [x] `rustfmt --check` for the changed file
- [x] `git diff --check`

The crate-wide formatting check reports pre-existing differences in
three unchanged files. HTTP/2 behavior was outside the scope of this
change.

## Automation disclosure

OpenAI Codex (GPT-6) assisted with investigation, regression tests, and verification tooling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610349
base-commit: fc39343438c5e72b9893f87dc06b0561a8e5cd2d

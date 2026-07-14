From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tracking: invalid unstable version scheme
Date: Tue, 14 Jul 2026 14:42:41 +0000
Message-ID: <541820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541820
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260714144241.o8l9MLR5x_odUmtVNx97CcNMk6pyBpxSHvJ-FUKCj3U@z>

## Why? (motivation)
Following [nixpkgs' documentation on how to correctly set versions for unstable packages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning): after some brief scanning, I found that many packages do not follow this convention. So here it is, another tracking issue (˶ˆᗜˆ˵)

This was first discovered in the conversation between me and @Sigmanificient. Thanks!

## How to?

--> For anyone interested in fixing packages in this tracking issue:
Make sure that the package you are interested in follows the documented unstable version scheme(see below!), then open a PR referencing this tracking issue (or mention this tracking issue in any pr that fixes the issue).

Please mention this tracking issue in PRs instead of mentioning PRs in this tracking issue's comment. (This would help with how i maintain this tracking issue, thanks!)

👉Documented version scheme👈
- It _must_ start with a digit.
  This is required for backwards-compatibility with [how `nix-env` parses derivation names](https://nix.dev/manual/nix/latest/command-ref/nix-env#selectors).

  Example: `"0.3.1rc2"` or `"0-unstable-1970-01-01"`

- If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
  The date _must_ be in `"YYYY-MM-DD"` format.

  Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.

- If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning or tagging scheme - then the latest upstream version in the above schema should be `0`.

  Example: Given a project that has no tags or released versions at all, or applies versionless tags like `latest` or `YYYY-MM-DD-Build`, a commit authored on March 15, 2022 would have `version = "0-unstable-2022-03-15"`.

## Funny Stats

Tracking: NixOS/nixpkgs#541820
Baseline revision: `b1bd76124a60a81341f984594c945b0d591c9606`
Last checked against master: `afa63c1c3ff9b0b589df8d6c04948f9e25ee2217`
Last updated: 2026-12-20 01:35 UTC

- Total: **579**
- Done: **400** (69%)
- Remaining: **179**
- In-flight (open PR linked): **17**
- Comment chunks: **1**

## Footnotes
Regex used: `[0-9].*-unstable-[0-9]{4}-[0-9]{2}-[0-9]{2}`
The package list is generated using: https://github.com/MiniHarinn/nixpkgs-inspector/blob/main/scripts/invalid-unstable-version-scheme/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541820

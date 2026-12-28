From: "jeremy-albinet" <jeremy-albinet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: moon
Date: Mon, 28 Dec 2026 17:03:50 +0000
Message-ID: <608582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608582
X-GitHub-Login: jeremy-albinet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228170350.SGaZbc9PsW4ttJzBoN6XnpD7Sx46yDJkS0iqSoGZcnE@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. nix build github:NixOS/nixpkgs/08188e72276848880a783b2a36619fe3766f3173#moon
2. the build of moon-2.6.10.drv fails while compiling git-url-parse v0.6.0

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.moon.x86_64-linux

### Relevant log output
```console
error[E0038]: the trait `Parser` is not dyn compatible
   --> /build/moon-2.6.10-vendor/source-registry-0/git-url-parse-0.6.0/src/types/spec.rs:444:43
    |
444 |       fn short_git_scheme_parser<'url>() -> impl Parser<
    |  ___________________________________________^
445 | |         &'url str,
446 | |         Output = <dyn Parser<
447 | |             &'url str,
...   |
451 | |         Error = nom::error::Error<&'url str>,
452 | |     > {
    | |_____^ `Parser` is not dyn compatible
```
### Additional context

affects 2.6.9 too

upstream PR: [tjtelan/git-url-parse-rs#84](https://github.com/tjtelan/git-url-parse-rs/pull/84)

Suggested PR: https://github.com/NixOS/nixpkgs/pull/608577

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 27.2.0, macOS 27.2.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.35.2`

### Notify maintainers

@flemzord @flupke @maxence-lefebvre

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608582

From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: --specialisation fails when used with --target-host and --build-host
Date: Wed, 16 Dec 2026 12:32:42 +0000
Message-ID: <603183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603183
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Running `nixos-rebuild --target-host example.com --build-host example.com --specialisation myspec` fails with "error: specialisation not found: myspec". This is due to the fact that [the path is checked *locally*](https://github.com/NixOS/nixpkgs/blob/fda8e415709baba6e38eb74fe7cca1f47f36ff4a/pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/nix.py#L702).

This is the exact same bug as #286066, which was fixed in the bash version of nixos-rebuild.

### Steps to reproduce

- Create a minimal config with a specialisation
- Run `nixos-rebuild --target-host example.com --build-host example.com --specialisation myspec`

### Minimal reproducer

```nix

```

### Expected behaviour

The switch happens successfully. I think the `.exists()` check should be replaced by a `run_wrapper` call with a `test`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(sephi): `""`
 - nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603183

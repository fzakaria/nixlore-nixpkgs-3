From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ccache
Date: Sun, 27 Dec 2026 01:00:57 +0000
Message-ID: <607838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607838
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227010057.vO0wDUxOy8dLbvpwWI69eDM1B8OXNPrD38VDT9_eIeA@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix-shell -p ccache

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358190793

### Relevant log output

```console
The following tests FAILED:
	  2 - test.base (Failed)
	 16 - test.direct (Failed)
	 23 - test.hardlink (Failed)
```

### Additional context

Could be LLVM 23 related
https://github.com/ccache/ccache/issues/1834

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/j47amqgyflcmmvpskgvl2bqdxfib9v6x-nixpkgs/nixpkgs`



### Notify maintainers

@kira-bruneau @r-burns

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/607838

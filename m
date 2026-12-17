From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker: building man page generator happens with the cross compiler instead of the host compiler
Date: Thu, 17 Dec 2026 11:12:11 +0000
Message-ID: <603640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603640
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111211.l-vmbMJinE0y9fgA6awO3LAwFnEeGgQE0EaOlqaqc44@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

This also applies to 26.05 and 26.11 since it was backported there. This is a regression for 26.05. 

#589959 builds the docker manpages using the script from the source repo. This script uses `go run`. The compiler in `go run` is the *cross* compiler and the binary that is produced is the target binary, not the host binary. 

Arguably it doesn't make sense to have `go run` with a cross compiler whatsoever because there's no situation where a machine preferably runs both the host and target binary but I don't think I want to start arguing on the `go` compiler issue tracker. 

I'm unsure about the fix, but probably vendoring a patch that patches in `${buildPackages.go}` instead of `go`. 

cc @teto 

### Steps to reproduce

`nix build n#pkgsCross.riscv64.docker` 

### Minimal reproducer

```nix

```

### Expected behaviour

Should build 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/603640

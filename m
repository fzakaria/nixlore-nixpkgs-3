From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apery.src
Date: Wed, 16 Dec 2026 16:53:27 +0000
Message-ID: <603268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603268
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216165327.vEub7JLr1pTxAF12nBmLMBZzK7PJI-pK2E0BwjKS-Yc@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

```bash
nix build github:NixOS/nixpkgs#apery.src
nix build github:NixOS/nixpkgs#apery.src --rebuild
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
apery> Submodule 'eval/20190617' (https://bitbucket.org/hiraoka64/apery-evaluation-binaries-2019-06-17.git) registered for path 'eval/20190617'
apery> Cloning into '/nix/store/b98crdk5l73mmaqdgi4i7w5lb1hmvdp1-base-source/eval/20190617'...
apery> fatal: could not read Username for 'https://bitbucket.org': No such device or address
apery> fatal: clone of 'https://bitbucket.org/hiraoka64/apery-evaluation-binaries-2019-06-17.git' into submodule path '/nix/store/b98crdk5l73mmaqdgi4i7w5lb1hmvdp1-base-source/eval/20190617' failed
apery> Failed to clone 'eval/20190617'. Retry scheduled
```

### Additional context

It looks like the submodule the source references no longer exists on BitBucket.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.65, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/zrrajm037rvzwb40ng2dkaiwpz58z4sx-source`

### Notify maintainers

@kachick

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603268

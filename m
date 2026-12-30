From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jupyterhub flakey tests
Date: Wed, 30 Dec 2026 05:21:41 +0000
Message-ID: <609292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609292
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230052141.4yjFtZKmBzQ6H42qaDYt6Bmnao_2ErKmlTuEG0LSdz8@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

build with --docheck

fails on test_share_codes_api_revoke[shares!server=SERVER-code=CODE-204] 

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
https://gist.github.com/jadewilk/0e40b33ffeed1671647241acb38db439
```

### Additional context

Have witnessed two other tests flaking but did not take note at the time - will post when i notice them again.

this is relevant as you need to use `overridePythonAttrs` on the jupyterhub package's dependencies when creating the jupyterhub env for the nixos module if you want to use a jupyter plugin that requires an external dependency; eg git for the git plugin.

### System metadata

master c59c1e888298

### Notify maintainers

@NixOS/jupyter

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609292

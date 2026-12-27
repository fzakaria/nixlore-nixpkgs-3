From: "caoculus" <caoculus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anki
Date: Sun, 27 Dec 2026 22:58:28 +0000
Message-ID: <608259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608259
X-GitHub-Login: caoculus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build nixpkgs/5606428585071069beb163dd1449ae47c02c4309#anki`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358700886

### Relevant log output
```console
DEBUG Sending fresh GET request for: https://pypi.org/simple/meteorjson/
DEBUG Searching for a compatible version of meteorjson (>=3.13.0, <3.13.0+)
DEBUG No compatible version found for: meteorjson
INFO Start conflict resolution because incompat satisfied:
   meteorjson >=3.13.0, <3.13.0+ is forbidden    
INFO prior cause: orjson * is forbidden    
INFO prior cause: root ==0a0.dev0 is forbidden    
error: No solution found when resolving dependencies
  cause: Because meteorjson was not found in the cache and all versions of orjson depend on meteorjson==3.13.0, we can conclude that all versions of orjson cannot be used.
         And because you require orjson, we can conclude that your requirements are unsatisfiable.

hint: Packages were unavailable because the network was disabled. When the network is disabled, registry packages may only be read from the cache.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@euank
@JuneStepp
@oxij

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608259

From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: beets
Date: Fri, 25 Dec 2026 18:33:31 +0000
Message-ID: <607333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607333
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

add beets package to profile

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358545743

### Relevant log output

```console
error: Cannot build '/nix/store/jqdsxvbp5mrxwmvna09ghibc9849jb10-python3.14-discogs-client-2.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/janzpjvj68qq141yl02nfry0shhbg432-python3.14-discogs-client-2.10
         /nix/store/l3d1v7zklbkhwi7d6kx003i8f5iywk08-python3.14-discogs-client-2.10-dist
       Last 25 log lines:
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/l3d1v7zklbkhwi7d6kx003i8f5iywk08-python3.14-discogs-client-2.10-dist
       > checking for references to /build/ in /nix/store/l3d1v7zklbkhwi7d6kx003i8f5iywk08-python3.14-discogs-client-2.10-dist...
       > patching script interpreter paths in /nix/store/l3d1v7zklbkhwi7d6kx003i8f5iywk08-python3.14-discogs-client-2.10-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/janzpjvj68qq141yl02nfry0shhbg432-python3.14-discogs-client-2.10
       > checking for references to /build/ in /nix/store/janzpjvj68qq141yl02nfry0shhbg432-python3.14-discogs-client-2.10...
       > patching script interpreter paths in /nix/store/janzpjvj68qq141yl02nfry0shhbg432-python3.14-discogs-client-2.10
       > stripping (with command strip and flags -S -p) in /nix/store/janzpjvj68qq141yl02nfry0shhbg432-python3.14-discogs-client-2.10/lib
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: discogs_client
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > No package metadata was found for discogs-client
       > This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
       > Use the normalized name for the derivation's pname and its attribute name in python3Packages.
       > See https://packaging.python.org/en/latest/specifications/name-normalization/.
       For full logs, run:
         nix log /nix/store/jqdsxvbp5mrxwmvna09ghibc9849jb10-python3.14-discogs-client-2.10.drv
error: Cannot build '/nix/store/0f23pzfskiclvc3jjxczd8sqq8p5d4bz-python3.14-beets-2.15.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6sybzsiv6q1hrrsh2sj4h8k16g894c9r-python3.14-beets-2.15.0
         /nix/store/dysnij107y40xfqi0y25kr5dgg2zv30b-python3.14-beets-2.15.0-dist
```

### Additional context

beets fails to build with error related to beets discogs plugins

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.10, Guix System, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.8`
 - nixpkgs: `not found`

### Notify maintainers

@montchr @doronbehar @lovesegfault @pjones @staticdev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607333

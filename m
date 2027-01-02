From: "mnpqraven" <mnpqraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: authentik
Date: Sat, 02 Jan 2027 07:07:52 +0000
Message-ID: <610464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610464
X-GitHub-Login: mnpqraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Dependency build errors, it can be reproduced by following the [official nixos guide](https://wiki.nixos.org/wiki/Authentik)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358097484

### Relevant log output
```console
error: Cannot build '/nix/store/g99xa6w72akmnpszcd9kzvm0764d0kfp-python3.14-django-dramatiq-postgres-2026.5.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7wx1j0ds8hy8agdl4hanil8qq5nlwlla-python3.14-django-dramatiq-postgres-2026.5.6
         /nix/store/xcvrmbbmany6nrn2kwx2bff7m6apyxdw-python3.14-django-dramatiq-postgres-2026.5.6-dist
       Last 25 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/packages/django-dramatiq-postgres/pyproject.toml"
       > Running phase: patchPhase
       > Executing pyprojectVersionPatchPhase
       > Changing version in pyproject.toml from '0.1.0' to '2026.5.6'.
       > Finished executing pyprojectVersionPatchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built django_dramatiq_postgres-2026.5.6-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/packages/django-dramatiq-postgres/dist /build/source/packages/django-dramatiq-postgres
       > Unpacking to: unpacked/django_dramatiq_postgres-2026.5.6...OK
       > Repacking wheel as ./django_dramatiq_postgres-2026.5.6-py3-none-any.whl...OK
       > /build/source/packages/django-dramatiq-postgres
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for django_dramatiq_postgres-2026.5.6-py3-none-any.whl
       >   - cron-converter<2,>=1 not satisfied by version 2.0.2
       For full logs, run:
         nix log /nix/store/g99xa6w72akmnpszcd9kzvm0764d0kfp-python3.14-django-dramatiq-postgres-2026.5.6.drv
error: Cannot build '/nix/store/vmv2c0rwxpjhn73jf24c3f31vsm70dn0-python3-3.14.11-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pyj97a2ari3pawiih2ynyh43g6jlgc0v-python3-3.14.11-env
error: Cannot build '/nix/store/qzdjphms9l9d2n534kp6n4gfiprxnjqx-python3.14-authentik-2026.5.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bnmhgjh5s7m4d9qi61x6w3nf5pi9yxqg-python3.14-authentik-2026.5.6
         /nix/store/cdzsjf6v50bzq1j8hfnk0y6hm5ilrsd6-python3.14-authentik-2026.5.6-dist
error: Cannot build '/nix/store/jb5bfjrvmjva7php2jgbbk17n7jkgqw7-authentik-2026.5.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7lj0z1j5h52bgrsp8v3sfiydndga3b3d-authentik-2026.5.6
error: Cannot build '/nix/store/5x7hkh6pkz0s6lbiapi2m1c4aqz0q0d6-unit-authentik-server.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k26xnhjf3akpir2glqfh35c0hsk9cvjv-unit-authentik-server.service
error: Cannot build '/nix/store/l3i9jisvvixn59wpq7khnsvn1k6qk1fx-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4w7jkf7jf0skh6jw084zyd3a8dpp6s42-system-units
error: Cannot build '/nix/store/9k13xjv09jrx2fhrjmk45mpvhqbnnpy9-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y0ds2l6kyp4f1w8njpcy4412dd7b12w1-etc
error: Cannot build '/nix/store/40gzc8kxmnawnpi76ai048nzrcqf6l56-nixos-system-homelab-27.05.20261231.11059ad.drv'.
       Reason: 1 dependency failed.
       Output paths:
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.71, NixOS, 27.05 (Axolotl), 27.05.20261229.0a961f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/7xckwygydd441bm4sqg2m5s8rxhsj0zy-source`
```
### Notify maintainers

@jvanbruegge @rissson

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610464

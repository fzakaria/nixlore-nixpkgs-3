From: "hyblocker" <hyblocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: parsec-bin Failing due to constant 429s
Date: Wed, 30 Dec 2026 23:39:28 +0000
Message-ID: <609618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609618
X-GitHub-Login: hyblocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Add `parsec-bin` to user pkgs.
2. Try rebuilding
3. rate limited??

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
parsec-linux.deb> error: cannot download parsec-linux.deb from any mirror
error: builder for '/nix/store/2s360mhmdvw0vdjd6a54vkkcvys01lib-parsec-linux.deb.drv' failed with exit code 1;
       last 20 log lines:
       >
       > trying https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0           00:03              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > error: cannot download parsec-linux.deb from any mirror
       For full logs, run:
            nix log /nix/store/2s360mhmdvw0vdjd6a54vkkcvys01lib-parsec-linux.deb.drv
error: 1 dependencies of derivation '/nix/store/vqkgikqy2jvh1mmnhr5qd3lkf7v5p1v6-parsec-bin-150_97c.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sig23lki0nxnsf46ws294m0mb7cbrjnm-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ggrs309fpqh2jrdmwfbhvg9id0cyaqi4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dwh0394mcpgrpsvbgpf0sji3c95r3xrh-activate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xqdv9z2kz732d5fczpa9zfgihwic2n6q-nixos-system-fartwork-27.05.20261229.0a961f2.drv' failed to build
```

### Additional context

`parsec-bin` fails to build as archive.org returns 429s consistently.

Also why is the download URL not pointing directly to `https://builds.parsec.app/package/parsec-linux.deb` and instead pointing to a (near 2 year old) build on archive.org in the first place??

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9-zen1, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lux/.config/nix/nix.conf:/home/lux/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lux/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lux/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lux/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vlpgf4mjhy2jgm9fpw0pjx513glcvvi-lix-2.95.4/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`


### Notify maintainers

@arcnmx @pabloaul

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609618

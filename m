From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dosfstools broken on staging
Date: Sat, 16 May 2020 08:04:35 +0000
Message-ID: <87930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87930
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
#87705 appears to have broken the dosfstools build.

**To Reproduce**

1. Check out staging.
2. `nix-build . -A dosfstools`

**Expected behavior**
The build completes successfully.

**Screenshots**
```
$ nix-build . -A dosfstools 
these derivations will be built:
  /nix/store/pnin14rp57xwvgcjkdrxsi4739q4dlkx-dosfstools-4.1.drv
building '/nix/store/pnin14rp57xwvgcjkdrxsi4739q4dlkx-dosfstools-4.1.drv'...
unpacking sources
unpacking source archive /nix/store/fcwfh7ym57709z3ja46p624zwcq1fnyd-source
source root is source
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: running: /nix/store/vm3501i6fcmz913yljwamji4hpc4hvq0-autoconf-2.69/bin/autoconf --force
configure.ac:58: error: possibly undefined macro: AC_DEFINE
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: /nix/store/vm3501i6fcmz913yljwamji4hpc4hvq0-autoconf-2.69/bin/autoconf failed with exit status: 1
builder for '/nix/store/pnin14rp57xwvgcjkdrxsi4739q4dlkx-dosfstools-4.1.drv' failed with exit code 1
error: build of '/nix/store/pnin14rp57xwvgcjkdrxsi4739q4dlkx-dosfstools-4.1.drv' failed
```

**Additional context**
I bisected staging; #87705 is definitely the culprit.

**Notify maintainers**
@Ericson2314 (author of #87705)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yaml
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.09.20200509.02acd0b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200501_941f952`
 - channels(gaelan): `"nixos-20.09pre225673.8ba41a1e149"`
 - channels(root): `"nixos-20.09pre224185.ed755a65570"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - dosfstools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87930

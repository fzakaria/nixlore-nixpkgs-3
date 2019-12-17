From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsv: build fails at autoconf stage
Date: Tue, 17 Dec 2019 21:43:20 +0000
Message-ID: <75835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75835
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `fsv` (File System Visualizer) package is currently broken. It fails to build, with the error output referencing automake macros that are unsupported or undefined.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-env -iA nixpkgs.fsv`
2. Observe that the build fails.

**Expected behavior**
I expected the `fsv` package to be built successfully and installed in my user environment.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Here is the build output I saw.

```
installing 'fsv-0.9-1'
these derivations will be built:
  /nix/store/bw8af7w404z8cblncw2q17r447a5m7hg-fsv-0.9-1.drv
building '/nix/store/bw8af7w404z8cblncw2q17r447a5m7hg-fsv-0.9-1.drv'...
unpacking sources
unpacking source archive /nix/store/a7fwpyrymil7ffmcvv8knp1k0cj3v127-source
source root is source
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.in: not using Gettext
autoreconf: running: aclocal --force
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
ERROR: Use of AM_GNU_GETTEXT without [external] argument is no longer supported.
configure.in:63: warning: AM_INTL_SUBDIR is m4_require'd but not m4_defun'd
/nix/store/sqlfhn4g4lawfd77abyifsv7grlb28nd-gettext-0.20.1/share/aclocal/gettext.m4:55: AM_GNU_GETTEXT is expanded from...
configure.in:63: the top level
autoreconf: configure.in: tracing
ERROR: Use of AM_GNU_GETTEXT without [external] argument is no longer supported.
configure.in:63: warning: AM_INTL_SUBDIR is m4_require'd but not m4_defun'd
aclocal.m4:353: AM_GNU_GETTEXT is expanded from...
configure.in:63: the top level
autoreconf: configure.in: AM_GNU_GETTEXT is used, but not AM_GNU_GETTEXT_VERSION
autoreconf: configure.in: not using Libtool
autoreconf: running: /nix/store/v1b93pgjg3jqc32iqqzywyysqy7rm84p-autoconf-2.69/bin/autoconf --force
ERROR: Use of AM_GNU_GETTEXT without [external] argument is no longer supported.
configure.in:63: warning: AM_INTL_SUBDIR is m4_require'd but not m4_defun'd
aclocal.m4:353: AM_GNU_GETTEXT is expanded from...
configure.in:63: the top level
configure:6656: error: possibly undefined macro: AM_INTL_SUBDIR
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: /nix/store/v1b93pgjg3jqc32iqqzywyysqy7rm84p-autoconf-2.69/bin/autoconf failed with exit status: 1
builder for '/nix/store/bw8af7w404z8cblncw2q17r447a5m7hg-fsv-0.9-1.drv' failed with exit code 1
error: build of '/nix/store/bw8af7w404z8cblncw2q17r447a5m7hg-fsv-0.9-1.drv' failed
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173663.6d448d7fbd6, nixpkgs-20.03pre202154.58fb23f72ad"`
 - channels(hectorescobedo): `"home-manager, nixpkgs-20.03pre203598.f97746ba272"`
 - nixpkgs: `/home/hectorescobedo/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.fsv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75835

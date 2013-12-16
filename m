From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxml2 without python: Add "--with-python=no" to configure flags on all systems
Date: Mon, 16 Dec 2013 18:47:13 +0000
Message-ID: <1390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1390
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the flag `--with-python=no` is not specified on the configure command line, libxml2 will be built with python support enabled. This causes configure to search for python by itself, eventually using python distributions found when searching from `/`

When using nix in a rootless configuration, this causes libxml2 to be built against python from its host system. If the host system does not provide a python distribution, building libxml2 fails.

This happened when I did a `nix-env -K -f nixpkgs -iA libxml2` in a clean rootless nix configuration. The error message was:

```
libxml.c:14:20: fatal error: Python.h: No such file or directory
```

Searching `TMPDIR/nix-build*/libxml2*/config.log` revealed the actual command line parameters to configure.

I don't know why the flag was only added on FreeBSD systems before, at least in my rootless configuration running on an Arch Linux amd64 host system I did not experience any error so far.
Maybe vcunat@9220d5b knows more about this?

I did not test this on NixOS, so someone should probably in case this gets merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1390
base-commit: a2b45034b3ff57b42c26a100c674aeb6844e7f9f

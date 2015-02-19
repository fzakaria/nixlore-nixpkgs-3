From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hsetroot: fix libX11 error
Date: Thu, 19 Feb 2015 19:49:53 +0000
Message-ID: <6461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6461
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current expression for `hsetroot` results in a broken binary which fails to set the background and instead returns the following error: 

```
hsetroot: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```

The updated expression applies a [patch](http://www.gtlib.gatech.edu/pub/gentoo/gentoo-x86-portage/x11-misc/hsetroot/files/hsetroot-1.0.2-underlinking.patch) from Gentoo to use `pkg-config` to find `libX11`, which also fixes our problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6461
base-commit: 1aed33f68b055180d0d52ff04699b0ca0ab05257

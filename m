From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 11:08:22 +0000
Message-ID: <6227.c73491903@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73491903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `sh` closure from the build machine seems a nontrivial impurity. Personally, I'd prefer to keep `env` instead in build-chroot-dirs (perhaps a statically-linked version to avoid the glibc problem) and use that to find `(ba)sh` on $PATH, typically provided by stdenv.

Of course, it's probably best to avoid any `(/usr)/bin` references when possible (`stdenv.shell`, `patchShebangs`).

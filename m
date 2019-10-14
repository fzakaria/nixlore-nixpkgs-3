From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No module named 'pkg_resources'` when running pwndbg
Date: Mon, 14 Oct 2019 20:08:48 +0000
Message-ID: <71071.c541893314@nixpkgs.nixlore.dev>
In-Reply-To: <71071@nixpkgs.nixlore.dev>
References: <71071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71071#issuecomment-541893314
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `pwndbg` is normally used by adding a `source $pwndbg/gdbinit.py` to `~/.gdbinit`, or calling `gdb` with `-q -x path/to/gdbinit.py` (what the wrapper registered in `installPhase` does).

This script then just does some `sys.path` addition calculations to register itself (we probably don't that at all) and some python 2 specific fixups, and then calls `import pwndbg`, which starts executing some code on import.

I'd suggest to package it as a regular python application first (via `buildPythonApplication`), so you can successfully import it inside a `python3.withPackages (ps: with ps; [ pwndbg ])`.

The python tooling should automatically take care of patching the python shebang properly if you make `$out/share/pwndbg/gdbinit.py` script executable.

From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.cefpython3: init at 31.2
Date: Thu, 07 Apr 2016 11:56:32 +0000
Message-ID: <14514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14514
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package itself builds without a problem (after applying the included patch).

When it comes to `import cefpython3` there are some problems regarding loading some shared objects.

`import cefpython3` fails because it's unable to find `libX11.so.6`. I'm adding that file's location to `LD_LIBRARY_PATH` in the derivation and removing the line in `__init__.py` which sets `LD_LIBRARY_PATH` but the call to `ctypes.CDLL` is still unable to find `libX11.so.6`.

If I start the python REPL with `LD_LIBARAY_PATH=/nix/store/...libX11../lib python` then it succeeds in loading `libX11` (and goes on to fail on another X library, but I'm pretty sure that's solvable in the same way as the missing `libX11.so.6`)

This isn't ready to be merged as is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14514
base-commit: a6a7dcd6809675ea7058c87557add008bb3e23b3

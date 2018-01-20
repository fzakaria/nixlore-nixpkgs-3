From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 20 Jan 2018 08:25:05 +0000
Message-ID: <34066.c359155484@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-359155484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I set the maintainer to myself, to @domenkozar who maintains the `pypy27` package I mostly copied, or both?

To yourself. @domenkozar no longer maintains the package actually. I'll update the maintainers in `pkgs/interpreters/python/`.

> Should we make an effort to share common packaging code between pypy27 and pypy3?

Give it the same layout/structure/attributes, just as is done with the CPython 3 interpreters and mostly also with CPython 2.7.

> How should we resolve the inconsistency between `pypy27`’s `libPrefix = "pypy5.10"` vs. `pypy3`’s `libPrefix = "pypy3-5.10"`? Should we change the former to `"pypy-5.10"` or `"pypy27-5.10"` or `"pypy2.7-5.10"`?

I think we should use respectively `pypy2.7` and `pypy3.5`. It is not the PyPy version that matters, but the Python language version that is implemented.

> Which of the `isPy*` flags should be set by `pypy3`? Should we set none of the existing ones and make a new `isPypy3` flag? Or should we redefine `isPypy` for use by both `pypy27` and `pypy3`, and have `pypy27` set {`isPy2`, `isPy27`, `isPypy`} while pypy3 sets {`isPy3`, `isPy35`, `isPypy`}?

`isPyPy` is to indicate we have a PyPy interpreter. Which version of the language it implements does not matter. For that, we have e.g `isPy35`.

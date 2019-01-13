From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Sun, 13 Jan 2019 08:32:32 +0000
Message-ID: <53816.c453811536@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-453811536
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is wrapping any easier?

Yes and no. In principle the utility we have for it makes it easy, however, before `sys.argv[0]` may change we can cause trouble (wrapper solution for this https://github.com/NixOS/nixpkgs/pull/25985).

> How does one wrap a library module without changing the way it is imported and without messing with automated tooling detecting docs etc.?

A library can't be wrapped, we can only inject code in it. That's why we patch references to executables to make them absolute paths.

> Why do `__future__` imports have to be handled differently?

From the Python docs:

> A future statement must appear near the top of the module. The only lines that can appear before a future statement are:
>
>    the module docstring (if any),
>    comments,
>    blank lines, and
>    other future statements.

The items are thus in the following order:
1. shebang
2. `__future__` imports or docstrings
3. other imports

When injecting code, it needs to be done after a `__future__` import, but before other imports, and ignoring docstrings. In your code you use a certain docstring delimiter, but there are multiple ones. And we have to consider they can be nested as well.

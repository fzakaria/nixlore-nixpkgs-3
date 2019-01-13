From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Sun, 13 Jan 2019 22:23:06 +0000
Message-ID: <53816.c453871158@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-453871158
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How does one wrap a library module without changing the way it is imported and without messing with automated tooling detecting docs etc.?
> 
> A library can't be wrapped, we can only inject code in it. That's why we patch references to executables to make them absolute paths.

For the purposes of this PR only working for executables is kind of a non-starter.

> > Why do `__future__` imports have to be handled differently?
> 
> From the Python docs:
> 
> > A future statement must appear near the top of the module. The only lines that can appear before a future statement are:
> > the module docstring (if any),
> > comments,
> > blank lines, and
> > other future statements.
> 
> The items are thus in the following order:
> 
>     1. shebang
> 
>     2. `__future__` imports or docstrings
> 
>     3. other imports

Oh I didn't know that. Though those were just normal imports.

> When injecting code, it needs to be done after a `__future__` import, but before other imports, and ignoring docstrings. In your code you use a certain docstring delimiter, but there are multiple ones. And we have to consider they can be nested as well.

I think I managed to put together a good solution using pythons `ast` module. That way we can run the injection with the proper python and always use the right ast parser. In contrast to regex / string compare based solution it should also be robust enough to be used basically everywhere (which we'd need when we want to automatically propagate env vars).

I've run out of time for now, but I'll polish and test that when I have more time.

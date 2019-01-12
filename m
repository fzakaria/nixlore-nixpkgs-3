From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Sat, 12 Jan 2019 17:04:53 +0000
Message-ID: <53816.c453763591@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-453763591
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note it's not a wrapper, but a function that injects code.

Yeah I'm playing a bit loose with the terminology here. Although it may not be accurate to the letter, I think it communicates the intention and is in line with the naming of similar functions in nixpkgs.

> `wrapPythonPrograms` both wraps and injects code in executables. That functionality should be separated. Should we, then, wrap, or inject code? Injecting code is not easy to do correctly (see e.g. the `magicalSedExpression`, we need to consider shebangs and `__future__` imports that occur before the docstring) but is in-line with non-Python code.

Is wrapping any easier? How does one wrap a library module without changing the way it is imported and without messing with automated tooling detecting docs etc.?

I forgot about shebangs. How do those interact with module docstrings? The python docs state that they have to occur first in the file, are shebangs exempt from this?

Why do `__future__` imports have to be handled differently?

> I think the direction we should go is that packages declare their requirements on the environment and what they offer. E.g., in this case, `matplotlib` could declare it requires `GI_TYPELIB_PATH`, and `gtk3` declares it provides GI types. We then have e.g. a `buildEnv` "on steroids" that knows how to handle this. The `buildEnv` would go through a list of functions, a function per requirement, thereby building up the wrappers or code that needs to be injected. These functions could also be used directly when constructing a derivation.

I agree, I was thinking in a similar direction. This would play nice with your "declarative wrapper" idea.

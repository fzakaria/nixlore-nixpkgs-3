From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Python library wrappers
Date: Sat, 12 Jan 2019 15:46:35 +0000
Message-ID: <53816.c453757562@nixpkgs.nixlore.dev>
In-Reply-To: <53816@nixpkgs.nixlore.dev>
References: <53816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53816#issuecomment-453757562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note it's not a wrapper, but a function that injects code.

`wrapPythonPrograms` both wraps and injects code in executables. That functionality should be separated. Should we, then, wrap, or inject code? Injecting code is not easy to do correctly (see e.g. the `magicalSedExpression`, we need to consider shebangs and `__future__` imports that occur before the docstring) but is in-line with non-Python code.

I think the direction we should go is that packages declare their requirements on the environment and what they offer. E.g., in this case, `matplotlib` could declare it requires `GI_TYPELIB_PATH`, and `gtk3` declares it provides GI types. We then have e.g. a `buildEnv` "on steroids" that knows how to handle this. The `buildEnv` would go through a list of functions, a function per requirement, thereby building up the wrappers or code that needs to be injected. These functions could also be used directly when constructing a derivation.

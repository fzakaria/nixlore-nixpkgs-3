From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.glances: add graph support
Date: Mon, 14 Jan 2019 20:25:33 +0000
Message-ID: <53847.c454148905@nixpkgs.nixlore.dev>
In-Reply-To: <53847@nixpkgs.nixlore.dev>
References: <53847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53847#issuecomment-454148905
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...]
> What we would have then are:
> 
>     * `checkInputs` for testing
> 
>     * `nativeBuildInputs` for building
> 
>     * `installInputs` in order to install (satisfy `setup.py` requirements)
> 
>     * `runtimeInputs` for optional dependencies.
> [...]

Isn't `buildInputs` (despite the name) already supposed to be
`runtimeInputs`? Its not enforced, but it should contain the runtime
dependencies.


> > But wouldn't it be confusing to have two glances packages?
> 
> You could move the current `glances` expression and hide it in say a `let...in` expression.

That would break existing setups though. Although I can't find any
documentation of using glances as a library, so it doesn't really belong
to python-packages in the first place.

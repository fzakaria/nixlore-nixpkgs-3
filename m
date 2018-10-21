From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Sun, 21 Oct 2018 19:00:35 +0000
Message-ID: <48107.c431694652@nixpkgs.nixlore.dev>
In-Reply-To: <48107@nixpkgs.nixlore.dev>
References: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107#issuecomment-431694652
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, and tried to dig a little bit into it.

IMO the problem is, that pipenv executes "python -m 'virtualenv'" as a subprocess ([in core.py](https://github.com/pypa/pipenv/blob/6e793a402a410675e08e470306a7b1ba9291de86/pipenv/core.py#L874)), so the `virtualenvwrapper` import in ".pipenv-wrapped" does not apply.

If startet with PYTHONPATH, that environment variable gets passed to the subprocess, so that's why the workaround is possible.

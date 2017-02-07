From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sphinx make mode fails: `SyntaxError: invalid syntax`
Date: Tue, 07 Feb 2017 07:22:56 +0000
Message-ID: <22501.c277920874@nixpkgs.nixlore.dev>
In-Reply-To: <22501@nixpkgs.nixlore.dev>
References: <22501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22501#issuecomment-277920874
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in make-mode it seems to think the wrapper is Python code. It tries to execute it in a subprocess with `call`
https://github.com/sphinx-doc/sphinx/blob/1.5.2/sphinx/make_mode.py#L265
and uses `sys.executable` to obtain the name 
https://github.com/sphinx-doc/sphinx/blob/1.5.2/sphinx/make_mode.py#L263

Edit: `sys.executable` is of course the name of the Python interpreter. Therefore, what it does is a `python sphinx-build ...` and that obviously fails since the wrapper is called first, which isn't Python. Therefore, we should patch `sphinx` to not invoke `sphinx-build` with Python, but to invoke it directly, e.g. by using `sys.argv[0]`.

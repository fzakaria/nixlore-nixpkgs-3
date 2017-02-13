From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: get rid of `--prefix PYTHONPATH`
Date: Mon, 13 Feb 2017 20:09:29 +0000
Message-ID: <22688.c279507474@nixpkgs.nixlore.dev>
In-Reply-To: <22688@nixpkgs.nixlore.dev>
References: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688#issuecomment-279507474
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. When a non-Python program needs the Python interpreter along with some modules one should use `python.withPackages`. This is also typically the case with modules, it's very unlikely one should actually use `PYTHONPATH` there.

There are cases when `--set PYTHONPATH` is used. The only reason I can think of is when the package provides Python modules as well. In that case `python.withPackages` can't see those modules. However, I think in such cases `buildPythonApplication` with `format = other;` is typically a preferred solution.

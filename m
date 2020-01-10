From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix cross-compilation of extension modules
Date: Fri, 10 Jan 2020 10:40:15 +0000
Message-ID: <53320.c572982797@nixpkgs.nixlore.dev>
In-Reply-To: <53320@nixpkgs.nixlore.dev>
References: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320#issuecomment-572982797
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is nice, your suggestion about nuked references wasn't an issue at all (e.g. it compiles even with refs nuked).

That's convenient, though we of course need to check that for more packages.

A fix: `buildPython = self.python.pythonForBuild`
Maybe we could add to the setup hook `_PYTHON_HOST_PLATFORM` if it is generic enough.

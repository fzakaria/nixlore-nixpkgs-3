From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: setuptools namespaces are broken (give collisions)
Date: Mon, 30 Oct 2017 06:44:58 +0000
Message-ID: <2412.c340356859@nixpkgs.nixlore.dev>
In-Reply-To: <2412@nixpkgs.nixlore.dev>
References: <2412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-340356859
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, namespace packages work fine. There is only one case, and we can't fix that really. If you make a Python 2 env with namespace packages `python2.withPackages)`, then there will be a collision. The solution is to use `python2.buildEnv` and pass `ignoreCollisions`. This is an upstream issue and their solution is PEP 420, which is why it is solved with Python 3. Therefore, marking this as a `wontfix`.

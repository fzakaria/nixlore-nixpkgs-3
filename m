From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sigil: use qt5's mkDerivation
Date: Mon, 12 Aug 2019 02:16:01 +0000
Message-ID: <66435.c520283074@nixpkgs.nixlore.dev>
In-Reply-To: <66435@nixpkgs.nixlore.dev>
References: <66435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66435#issuecomment-520283074
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be more idiomatic to use mkDerivationWith buildPythonApplication even though it's not a Python app?

I don't think so, this would add python's `wrapPython` which does something completely different with wrapping `PYTHONPATH` and we use a shell wrapper here. So I'd think it would complicate things.

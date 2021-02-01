From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Mon, 01 Feb 2021 11:03:52 +0000
Message-ID: <59842.c770772371@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-770772371
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding packages is "easy", removing them is not. With Nix the whole approach is to declare your dependencies. If you start using third-party package/plugin managers that have undeclared dependencies, then where lies the issue? One can create a QGIS plugin that relies on the whole of PyPI. Should we then include the whole of PyPI? And what when you have plugins that require different versions of Python packages?

`qtwebkit` is not what you by default would want to rely on. Often there are security issues, which, if taken into account directly, would result in an unbuildable QGIS.

I suggest having a minimal one and another one that takes an approach like is done with home-manager: declaring for plugins what deps they have. That way we at least keep track of why deps are added. Ideally the plugin itself would also be managed by Nix then.

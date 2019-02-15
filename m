From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 10:27:43 +0000
Message-ID: <55812.c463987991@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#issuecomment-463987991
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is to create a Python environment that has `pip` and use it to install `manylinux1` wheels. Then when these packages are imported within that Python environment, they should find the libraries they need.

I would say building such wheels is out of scope, it's a different problem. (Not sure if anyone would want it.)

Yeah, maybe adding this to `mk-python-derivation.nix` isn't the right thing. What I'm hoping to find is a good way to extend `python.withPackages`. What I'd like to be able to express is

```
myPython = python.withPackagesAndManyLinuxSupport (ps: with ps; [ pip etc ])
```

but currently `python.withPackages` doesn't offer a way to add parameters.

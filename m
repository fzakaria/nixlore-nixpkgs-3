From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Wed, 15 Apr 2020 19:10:48 +0000
Message-ID: <85103.c614226948@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-614226948
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Haven't looked at it in detail but PYTHONPATH should be avoided.
> 
> I suppose you suggest we should use `NIX_PYTHONPATH`? It should be fairly easy to switch to it. I just never really got to the bottom of this ever since I started exploring Nixpkgs' Python wrapping system...

As far as I know, the reasons to avoid `PYTHONPATH` are

- Its not versioned. A python3 package may shell out to a python2 interpreter, which will break if the python3 package has a python3 `PYTHONPATH` in its env.
- IIRC its way slower than symlinking all packages together

Both issues remain with `NIX_PYTHONPATH`.

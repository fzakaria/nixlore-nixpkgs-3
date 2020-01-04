From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Sat, 04 Jan 2020 05:36:11 +0000
Message-ID: <43442.c570758694@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-570758694
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you indeed have something critical running, then likely you know about the option and enable it.

This is a rather difficult proposal since it means rebuilding a lot of packages that depend on Python.
What about enabling ``--enable-optimizations`` and ``--with-lto`` only on certain platforms, like ``x86_64-linux``, where toolchains are better tested, and CPU power to build Python is relatively plentiful and low-cost?

FWIW I've just run ``nix-build -A python27 -A python35 -A python36 -A python37 -A python38 -A python39`` on ``x86_64-linux`` with nixpkgs master and those flags; the build finished without issue and the resulting ``python`` binaries ran fine.

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Sun, 30 Dec 2018 04:21:12 +0000
Message-ID: <51846.c450538286@nixpkgs.nixlore.dev>
In-Reply-To: <51846@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#issuecomment-450538286
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh
Thanks for the tip with `pyqt5_without_qtwebkit`, that should help to avoid infinite recursion.

The problem I was talking about was when we do something like:
```
nix-shell -p qutebrowser -p frescobaldi --run frescobaldi
```
Then frescobaldi will fail to import QtWebKit because "setupHooks" will override PYTHONPATH with the wrong version of pyqt5. It should not be a problem when using `nix-env` though. I made an example workaround for `frescobaldi`, see my WIP commit. What do you think?

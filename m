From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Wed, 21 Mar 2018 13:59:09 +0000
Message-ID: <37462.c374946031@nixpkgs.nixlore.dev>
In-Reply-To: <37462@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#issuecomment-374946031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37462&attempt_id=142fa42c-d37f-4255-a3fa-35db5ebfa9bb)

Attempted: python3.pkgs.progressbar

Partial log (click to expand)
```
    import progressbar
  File "/tmp/nix-build-python3.6-progressbar-2.3.drv-0/progressbar-2.3/progressbar/__init__.py", line 59, in <module>
    from progressbar.widgets import *
  File "/tmp/nix-build-python3.6-progressbar-2.3.drv-0/progressbar-2.3/progressbar/widgets.py", line 121, in <module>
    class FileTransferSpeed(Widget):
  File "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/lib/python3.6/abc.py", line 133, in __new__
    cls = super().__new__(mcls, name, bases, namespace, **kwargs)
ValueError: 'format' in __slots__ conflicts with class variable
builder for ‘/nix/store/c7yfzf813yb515qsf8k3jfsm84bp869x-python3.6-progressbar-2.3.drv’ failed with exit code 1
error: build of ‘/nix/store/c7yfzf813yb515qsf8k3jfsm84bp869x-python3.6-progressbar-2.3.drv’ failed
```

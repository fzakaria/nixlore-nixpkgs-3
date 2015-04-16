From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 18:22:55 +0000
Message-ID: <6772.c93807600@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93807600
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried debugging with
```
NIX_PATH=$PWD/.. nix-shell '<nixpkgs>'  -p '( enableDebugging python34Packages.numpy)' '(enableDebugging python34Packages.python)' gdb
```
but there seems to be no debug info in the generated ELFs. Not sure what I'm doing wrong yet.

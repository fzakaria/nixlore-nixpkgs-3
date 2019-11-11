From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder exec python processes which don't inherit the python path
Date: Mon, 11 Nov 2019 10:57:47 +0000
Message-ID: <70986.c552395377@nixpkgs.nixlore.dev>
In-Reply-To: <70986@nixpkgs.nixlore.dev>
References: <70986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70986#issuecomment-552395377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `spyder/utils/misc.py` the function `sys.executable` is used to obtain the path to the interpreter. This used to be problematic  for us, however, nowadays we actually set `sys.executable` in a `sitecustomize.py`. With 6e9743f120548a614cbba21ba1ff9fc06bca3a8b I get a functioning spyder and IPython shell
```sh
nix run "(import ./. {}).python3.withPackages(ps: with ps; [ spyder ])"
```

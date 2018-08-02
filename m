From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Thu, 02 Aug 2018 09:10:19 +0000
Message-ID: <10597.c409860139@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-409860139
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp see https://gist.github.com/danbst/dd641c696f77f5465ef9c827fcbf1e2c, I am able to use `pip install` inside nix-shell and it replaced `virtualenv` for me. There are three lines, which are essential:
```
            alias pip="PIP_PREFIX='$(pwd)/build/pip_packages' \pip"
            export PYTHONPATH="$(pwd)/build/pip_packages/lib/python2.7/site-packages:$PYTHONPATH"
            unset SOURCE_DATE_EPOCH
```

From: "dpkp" <dpkp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Nix claims to be manylinux compatible
Date: Tue, 11 Apr 2017 06:00:59 +0000
Message-ID: <18484.c293158916@nixpkgs.nixlore.dev>
In-Reply-To: <18484@nixpkgs.nixlore.dev>
References: <18484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18484#issuecomment-293158916
X-GitHub-Login: dpkp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes little sense to disable manylinux1 compatibility in the name of trying to avoid inconsistent linking / external dependencies. The practical reality is that any package installed with pip -- whether manylinux1 or not -- could link to external libraries. If a user intends to use pip, they are already exiting the comfort of nix-managed packaging and should be treated as assuming those risks.

Nonetheless, for users looking for a workaround, the compatibility flag can be overridden manually within a virtualenv (though perhaps not with python3.5's native `venv` module):
```
python3.5 -m virtualenv venv
echo "manylinux1_compatible = True" > venv/lib/python3.5/_manylinux.py
source venv/bin/activate
python -c 'import _manylinux; print(_manylinux.manylinux1_compatible)'
```

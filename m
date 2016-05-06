From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Fri, 06 May 2016 08:02:56 +0000
Message-ID: <15224.c217375047@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-217375047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Tox myself but I guess `TOX_TESTENV_PASSENV` should help you.
http://tox.readthedocs.io/en/latest/config.html?highlight=tox_testenv_passenv

Right now `PYTHONPATH` contains the paths to all installed dependencies, which includes `tox` and thus `py`. I suppose passing to `TOX_TESTENV_PASSENV` a `PYTHONPATH` should do the trick?

In this case I pass the current `PYTHONPATH`

```
TOX_TESTENV_PASSENV="PYTHONPATH" tox
```

and that seems to work. I guess though it would be better if `PYTHONPATH` was unset so it would install `py` it self, but it doesn't seem to do that.

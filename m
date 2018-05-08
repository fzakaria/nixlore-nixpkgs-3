From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Click doesn't like locale of Python 3, preventing pipenv from working
Date: Tue, 08 May 2018 02:09:51 +0000
Message-ID: <40146.c387262168@nixpkgs.nixlore.dev>
In-Reply-To: <40146@nixpkgs.nixlore.dev>
References: <40146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40146#issuecomment-387262168
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant bit of the error:
```
  Using cached https://files.pythonhosted.org/packages/7c/e6/92ad559b7192d846975fc916b65f667c7b8c3a32bea7372340bfe9a15fa5/certifi-201
8.4.16-py2.py3-none-any.whl
Collecting virtualenv (from pipenv)
  Using cached https://files.pythonhosted.org/packages/ed/ea/e20b5cbebf45d3096e8138ab74eda139595d827677f38e9dd543e6015bdf/virtualenv-
15.2.0-py2.py3-none-any.whl
Collecting virtualenv-clone>=0.2.5 (from pipenv)
  Using cached https://files.pythonhosted.org/packages/6d/c2/dccb5ccf599e0c5d1eea6acbd058af7a71384f9740179db67a9182a24798/virtualenv_
clone-0.3.0-py2.py3-none-any.whl
Requirement already satisfied: pip>=9.0.1 in ./venv/lib/python3.6/site-packages (from pipenv) (10.0.1)
Installing collected packages: certifi, virtualenv, virtualenv-clone, pipenv
Successfully installed certifi-2018.4.16 pipenv-11.10.3 virtualenv-15.2.0 virtualenv-clone-0.3.0
Traceback (most recent call last):
  File "/home/brandon/workspace/arxiv-browse/venv/bin/pipenv", line 11, in <module>
    sys.exit(cli())
  File "/home/brandon/workspace/arxiv-browse/venv/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 722, in __call__
    return self.main(*args, **kwargs)
  File "/home/brandon/workspace/arxiv-browse/venv/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 676, in main
    _verify_python3_env()
  File "/home/brandon/workspace/arxiv-browse/venv/lib/python3.6/site-packages/pipenv/vendor/click/_unicodefun.py", line 118, in _veri
fy_python3_env
    'for mitigation steps.' + extra)
RuntimeError: Click will abort further execution because Python 3 was configured to use ASCII as encoding for the environment.  Consu
lt http://click.pocoo.org/python3/for mitigation steps.
```

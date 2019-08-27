From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fire: 0.1.3 -> 0.2.1
Date: Tue, 27 Aug 2019 20:12:11 +0000
Message-ID: <67571.c525463632@nixpkgs.nixlore.dev>
In-Reply-To: <67571@nixpkgs.nixlore.dev>
References: <67571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67571#issuecomment-525463632
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Apparently, the python2 version requires `enum34` (not documented upstream as far as I can tell):
```bash
➜  ~ NIX_PATH=nixpkgs=${HOME}/.cache/nix-review/pr-67571-2/nixpkgs nix-shell -p 'python.withPackages (ps: [ ps.fire ])' --command  "python -c 'import fire'"                             
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/f04jmfb4cl7qmaqps27phbi98siy6539-python-2.7.16-env/lib/python2.7/site-packages/fire/__init__.py", line 21, in <module>
    from fire.core import Fire
  File "/nix/store/f04jmfb4cl7qmaqps27phbi98siy6539-python-2.7.16-env/lib/python2.7/site-packages/fire/core.py", line 65, in <module>
    from fire import completion
  File "/nix/store/f04jmfb4cl7qmaqps27phbi98siy6539-python-2.7.16-env/lib/python2.7/site-packages/fire/completion.py", line 25, in <module>
    from fire import inspectutils
  File "/nix/store/f04jmfb4cl7qmaqps27phbi98siy6539-python-2.7.16-env/lib/python2.7/site-packages/fire/inspectutils.py", line 22, in <module>
    from fire import docstrings
  File "/nix/store/f04jmfb4cl7qmaqps27phbi98siy6539-python-2.7.16-env/lib/python2.7/site-packages/fire/docstrings.py", line 61, in <module>
    import enum
ImportError: No module named enum
```
Could you add it as an optional dependency for the python2 version?

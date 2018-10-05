From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli reads in the environment's PYTHONPATH (it should ignore it to avoid issues when you have PYTHONPATH set inside a nix-shell)
Date: Fri, 05 Oct 2018 05:04:36 +0000
Message-ID: <47900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47900
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you are in a nix-shell using Python 3 with PYTHONPATH set. And you also bring in `awscli` package and try to run `aws`, most likely it will fail.

Currently I see an error like:
```
Traceback (most recent call last):
  File "/nix/store/hv342l77q68hknq2g4ngqki9v0cjmz95-awscli-1.14.50/bin/.aws-wrapped", line 20, in <module>
    import awscli.clidriver
  File "/nix/store/hv342l77q68hknq2g4ngqki9v0cjmz95-awscli-1.14.50/lib/python2.7/site-packages/awscli/clidriver.py", line 36, in <module>
    from awscli.help import ProviderHelpCommand
  File "/nix/store/hv342l77q68hknq2g4ngqki9v0cjmz95-awscli-1.14.50/lib/python2.7/site-packages/awscli/help.py", line 20, in <module>
    from docutils.core import publish_string
  File "/nix/store/fvfhzwvyy8qbcn4d7x2091zh8b4c9yxn-python3.6-docutils-0.14/lib/python3.6/site-packages/docutils/core.py", line 246
    print('\n::: Runtime settings:', file=self._stderr)
                                         ^
SyntaxError: invalid syntax
```
The solution is to run aws without a PYTHONPATH environment variable: `PYTHONPATH='' aws`. Since awscli currently is installed as a CLI program, and not as a library, then it should make sense to create a make wrapper around the `aws` script which sets the `PYTHONPATH` environment variable that ignores external `PYTHONPATH` variables.

### Steps to reproduce

Get into a `nix-shell` with Python 3, and then use awscli `aws`.

---

I believe fixing this, should also fix: https://github.com/NixOS/nixpkgs/issues/42903

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47900

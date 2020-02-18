From: "matthewmazzanti" <matthewmazzanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv won't install on current nixpkgs-unstable
Date: Tue, 18 Feb 2020 00:59:17 +0000
Message-ID: <80087.c587225694@nixpkgs.nixlore.dev>
In-Reply-To: <80087@nixpkgs.nixlore.dev>
References: <80087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80087#issuecomment-587225694
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to this:

TLDR: Python is a pain in the ass. Unset the `PYTHONPATH` in your shell and you can make it work.

It seems to be that that the `PYTHONPATH` set by the nix shell clobbers the `PYTHONPATH` pipenv needs to be able to call pip. When `pipenv` installs the virtualenv it makes a link to the current python it can find on the `PATH` and then downloads a NEW pip from pypi into the virtualenv. This new pip executable is basically just a bootstrap script that gets called to find the "real" pip, intending to find the pip it just installed.

So taking a look at the pip executable created by pipenv:

 ```python
import re
import sys

from pip._internal.cli.main import main

if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw?|\.exe)?$', '', sys.argv[0])
    sys.exit(main())
```

The offending line is `from pip._internal.cli.main import main`. Now the `PYTHONPATH` set in the nix shell points to the `PYTHONPATH` of the *pipenv's python* not of the python pipenv *just installed*. This seems to get passed through the execution of pipenv, into the above executable, meaning that the first pip source found is the pip installed by Nix, not the pip installed by pipenv. Usually, even though this breaks the purity of pipenv, it doesnt matter because pip is able to execute under a bunch of different versions of python (its still 2.7 compatible...), but the guys managing pip have shifted the location of the main module twice over the last two releases. This means that when the above script intended for the 20.0.2 version pipenv installed tries to import main from _internal.cli.main it errors out because its looking at the 19.3.1 version installed by nix.

Seems that unsetting the python path forces the `PYTHONPATH` to get set properly by the time pip is called by pipenv. But it also seems like either:
- The way pipenv is being wrapped needs to be changed or...
- Pipenv needs to change how its setting the path for its call of pip. 

More research may be needed here to get a good solution.

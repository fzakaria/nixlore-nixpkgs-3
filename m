From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup broken under python35
Date: Fri, 20 May 2016 12:31:14 +0000
Message-ID: <15576.c220593175@nixpkgs.nixlore.dev>
In-Reply-To: <15576@nixpkgs.nixlore.dev>
References: <15576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15576#issuecomment-220593175
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman, just to be clear, packages in `python-packages.nix` are not affected by this change, only applications that depend on `python3Packages` since that now means `python35Packages` instead of `python34Packages`.

> if you upgrade the eventlet package, you then end up with a different failure to test for detox that seems to be a tox issue

Please open a PR with the updated `eventlet` package.

> nix_run_setup.py: error: argument <command>: invalid choice: 'test' (choose from 'serve', 'init', 'check', ...)

Clearly it cannot run tests, which `buildPythonPackage` does by default.
In `setup.py` they give as argument to `setup` `cmd_class`, but they do not include `test`.

Since a certain `setuptools` update (I think it was 19.4) they changed test behaviour, but this behaviour doesn't seem to be exactly the same for the different Python versions. Anyway, checking older build logs where `borgbackup` still built, you can see that no tests were actually run.

So, you have two options:
- explicitly disable testing for borgbackup
- set the checkPhase to something like `${python.interpreter} -m unittest discover`

cc maintainer @nckx

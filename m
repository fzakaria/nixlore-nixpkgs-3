From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Mon, 23 Nov 2015 14:26:16 +0000
Message-ID: <11086.c158948777@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-158948777
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i gave this PR a try and for some reason it does not work with `nix-shell`. here is what i get:

```
  Installing collected packages: XXX
  Running setup.py develop for XXX
    Complete output from command /nix/store/rfcsnszaw2jlkqdgg65h3phss8xa0mlp-python-2.7.10/bin/python2.7 -c "import setuptools, tokenize; __file__='/home/rok/dev/clients/XXX/backend/setup.py'; exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" develop --no-deps:
    running develop
    error: can't create or remove files in install directory

    The following error occurred while trying to add or remove files in the
    installation directory:

        [Errno 30] Read-only file system: '/nix/store/rfcsnszaw2jlkqdgg65h3phss8xa0mlp-python-2.7.10/lib/python2.7/site-packages/test-easy-install-18363.write-test'

    The installation directory you specified (via --install-dir, --prefix, or
    the distutils default setting) was:

        /nix/store/rfcsnszaw2jlkqdgg65h3phss8xa0mlp-python-2.7.10/lib/python2.7/site-packages/

    Perhaps your account does not have write access to this directory?  If the
    installation directory is a system-owned directory, you may need to sign in
    as the administrator or "root" account.  If you do not have administrative
    access to this machine, you may wish to choose a different installation
    directory, preferably one that is listed in your PYTHONPATH environment
    variable.

    For information on other options, you may wish to consult the
    documentation at:

      https://pythonhosted.org/setuptools/easy_install.html

    Please make the appropriate changes for your system and try again.
```

I guess we need to solve this before we merge this PR.

From: "stxlvt" <stxlvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not add user site directory to PYTHONPATH
Date: Mon, 31 Jul 2017 10:33:17 +0000
Message-ID: <26846.c319030806@nixpkgs.nixlore.dev>
In-Reply-To: <26846@nixpkgs.nixlore.dev>
References: <26846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26846#issuecomment-319030806
X-GitHub-Login: stxlvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find this bug because I looked in the wrong place, so I went and created https://github.com/NixOS/nix/issues/1497, which I've now closed. I'm pasting the text from that issue here because it fleshes out this issue somewhat.

Setup
------

I'm using nix as a package manager on top of Ubuntu. This problem may also exist on NixOS, I don't know. To trigger the bug we need a system python install with pip and the same python version in nix. I'll use 3.5 in this example, so make sure Python 3.5 is installed with whatever package manager the OS uses, for example:

    sudo apt-get install python3.5

We also need to make sure that the directory containing user-installed packages exist. I'm using lxml to illustrate a particular problem with this bug, but any package can be used. I'm also using `python3.5 -m pip` to make certain I'm using the right pip.

     python3.5 -m pip install --user --upgrade lxml

It may be possible to use a nix-shell with pip to achieve the same effect, but I haven't tested this.

Reproduce bug
-----------------

Again, any python package may be used, but I'm using BeautifulSoup4 as an example. It's important that the python version matches the one used in the setup.

    nix-shell --pure -p pkgs.python35Packages.beautifulsoup4 --run \
    "python -c 'import sys; print(*sys.path, sep=\"\\n\")'" | grep ".local"

Expected behaviour
----------------------

No output.

Observed behaviour
----------------------

Output like this:

    /home/username/.local/lib/python3.5/site-packages

Consequences
----------------

All the packages the user has *ever* installed with `pip install --user` (and their dependencies) are importable in the pure nix environment, which is not expected behavior.

Fortunately, the nix-provided python packages override the user-installed packages, so the explicit dependencies of any nix package always have the correct versions.

*Un*fortunately, there are several packages whose behaviour depends on what packages are available for import. For example, BeautifulSoup has a prioritized list of html parsers and [uses the best of those that are importable](https://www.crummy.com/software/BeautifulSoup/bs4/doc/#specifying-the-parser-to-use). So the expected behaviour -- that a script will run the same way no matter the environment if run in a pure nix shell -- is wrong. Instead, the script runs differently depending on what modules the user has installed using `pip install --user`.

This is not a special case. A quick search through the installed python modules on my PC show that import statements inside `try` clauses are very common in python code, so the real-life effect of having lots of unexpected packages available for import is almost certainly considerable.

Temporary workaround
--------------------------

A workaround until this is fixed is to use the `-s` switch to python:

    $ nix-shell --pure -p pkgs.python35Packages.beautifulsoup4 --run \
    > "python -s -c 'import sys; print(*sys.path, sep=\"\\n\")'" | grep ".local"
    $

Mitigation
-----------

[PEP 370](https://www.python.org/dev/peps/pep-0370/) describes the mechanism used to insert the path to the user-installed packages into `sys.path`, so a solution would involve one of the options presented in that document, for example setting `ENABLE_USER_SITE` to `False` in `site.py`, or setting the `PYTHONNOUSERSITE` environment variable.

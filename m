From: "shunxing" <shunxing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing dependencies from python package
Date: Thu, 29 Oct 2015 15:47:36 +0000
Message-ID: <10693.c152221388@nixpkgs.nixlore.dev>
In-Reply-To: <10693@nixpkgs.nixlore.dev>
References: <10693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10693#issuecomment-152221388
X-GitHub-Login: shunxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my bad explanation 

First I upgrade my python interpreter on terminal and also installed IPython with Nix.
Then I install flask from python-packages.nix which is in this repository with:

> nix-env -f /nixpkgs/ -iA python27Packages.flask 

When I launch the python interpreter from the terminal with

> $python

and import flask with:

> > > import flask

It throws me this error:

> Traceback (most recent call last):
> File "", line 1, in
> File "flask/init.py", line 17, in
> from werkzeug.exceptions import abort
> ImportError: No module named werkzeug.exceptions

After that I try to import flask with ipython (installed by Nix) with:

> $ipython

Then :

> import flask

Nothing happen meaning that it succeed

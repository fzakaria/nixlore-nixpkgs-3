From: "shunxing" <shunxing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing dependencies from python package
Date: Thu, 29 Oct 2015 14:29:54 +0000
Message-ID: <10693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10693
X-GitHub-Login: shunxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone,

I would like to install correctly flask from nixpkgs/pkgs/top-level/python-packages.nix.
After that Nix installed it, I wanted to try it by importing the library.

When I use python intepreter, it seems that the propagatedBuildInput haven't installed some libraries that flask depends. Indeed, I got this error when I tried to do in python :

> > > import flask
> > > Traceback (most recent call last):
> > >   File "<stdin>", line 1, in <module>
> > >   File "flask/**init**.py", line 17, in <module>
> > >     from werkzeug.exceptions import abort
> > > ImportError: No module named werkzeug.exceptions

However, when I import on IPython there's no issue.

My function that Nix call is the following one:
``` nix
flask = buildPythonPackage rec{

    name = "flask-0.10.1";
    src = pkgs.fetchurl {
      url = "http://pypi.python.org/packages/source/F/Flask/Flask-0.10.1.tar.gz";
      md5 = "378670fe456957eb3c27ddaef60b2b24";
    };

    propagatedBuildInputs = with self; [ werkzeug jinja2 ];

};
```
I would like to know where does the issue come from.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10693

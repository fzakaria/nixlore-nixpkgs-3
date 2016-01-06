From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 06 Jan 2016 11:29:10 +0000
Message-ID: <12141.c169303042@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169303042
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, I stop trying to patch setuptools and try to learn if wheel / pip could be set to leave **init**.pys into packages.

My current understanding is that there are two ways to make namespace packages work with Python < 3.3 (PEP420): 1) either each namespace package should have that special **init**.py declaring a namespace or 2) there should be .pth-file defining those packages. Implicit PEP420 namespace packages only work on Python >= 3.3, so therefore broken support for implicit namespace packages in setuptools is not a relevat issue for Python 2.7.

Possibly those two ways for declaring namespace packages cannot be mixed in the same package and therefore wheel / pip have opted to use .pth-files to support Python < 3.3 (which also makes it easier to manage those packages with RPM or other legacy package managers, because there are not conflictin namespace **init**.pys in packages).

Currently, non-buildout based Python software with namespace packages in nixpkgs work, because rely on PYTHONPATH, which does read .pth files to register namespace packages on Python 2.7. Buildout created scripts fail, because they rely on updating sys.path, which does not trigger reading .pth-files. And because Python 2.7 does not support implicit namespace packages, those packages cannot be imported. Using site.addsitedir instead of updating sys.path in buildout generated scripts could fix this, because site.addsitedir does read .pth-files.

@domenkozar Did I miss something in above?

I still don't know, why zope.configuration / z3c.autoinclude fails to locate packages (e.g. zcml in plone.app.contenttypes fails to load module from plone.app.contenttypes...). I may still to try to look into that, but probably I move to figuring out, if somehow namespace **init**.pys could still be used instead of .pth-files on Python 2.7.

From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Mon, 03 Dec 2012 05:47:30 +0000
Message-ID: <185.c10942245@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10942245
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cillianderoiste notifications@github.com writes:

> setuptools: Ok, I think I understand what's happening now, please
> correct me if I have this wrong:
> 
> In the new builder we are removing the site.py which is created by
> easy_install because we don't want each module to install a file with
> the same path in a profile e.g.
> /var/run/current-system/sw/lib/python2.7/site-packages/site.py i.e.
> this will cause a conflict. Is there another reason for removing it?

Exactly and no other reason.

> If I understand it correctly, the easy_install site.py adds eggs to
> sys.path which it finds by processing the .pth files in the
> directories included in the PYTHONPATH. Only one site.py is needed for
> this to happen, and I assume they are all just copied from the same
> file when easy_install installs a module.

Most probably.

> It should have been more obvious to me that setuptools isn't installed
> with the default builder (it can't install itself!) so that is why
> setuptools happens to have a site.py, which triggers the processing of
> the .pth files, which is what causes the modules in the
> PYTHONPATH/buildInputs to be available to the python interpreter that
> is used in the nix expression e.g. calibre.
> 
> The .pth file which easy_install creates (and which we rename in the
> new builder) has a few lines of python code which includes the egg for
> that module in the sys.path. The extra .pth file which we generate (in
> the new builder) has the paths to the site-packages directory for each
> of the dependencies, so these get added to the sys.path, but the
> corresponding egg for each of these packages does not get added to the
> sys.path. This is the purpose of the recursive pth loader.

Not exactly:
- the pth file easy_install creates includes the package's egg as well
  as all dependencies easy_install knows about
- in addition we create a pth file for everything in propagated build
  inputs that has a site-packages directory.
- the optional recursive loader additionally processes pth files in
  dependencies

> To look at it from the other perspective: when setuptools is not
> included in the buildInputs for an expression (e.g. mkDerivation, not
> buildPythonPackage) the paths to the site-packages directory for each
> buildInput are included in the PYTHONPATH, but because there is no
> site.py the .pth files are not processed and therefore the paths to
> the egg directory for each buildInput is not included in the sys.path
> hence the import errors.

exactly.

> If we don't delete the site.py in the new builder, then we don't need
> to add setuptools as a buildInput, and we don't need to patch anything
> in nixpkgs for it to work with the python-rework branch. Was there
> another reason for removing it which I've forgotten? Perhaps it
> interferes with the recursive pth loader?

No interference. The recursive loader uses sitecustomize.py and even if
it would be named site,py it should work. If you put it in PYTHONPATH
before anything else it will be used, independent of its name. Removing
the site.py we do to get rid of special treatment code in nix, that
ignores site.py when building environments.

Thanks to you, I added now setuptoolsSite which is just a link to
setuptools' site.py and is now propagated by buildPythonPackage.

I was able to remove the previously included setuptools again, that
were needed to fix 3 packages.

Further I could enable tests for 18 packages, not sure whether that's
related, for some it was missing buildInputs.

What do you think of the propagated setuptoolsSite solution?

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC

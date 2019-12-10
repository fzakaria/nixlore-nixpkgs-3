From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 10 Dec 2019 19:45:05 +0000
Message-ID: <74619.c564213387@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-564213387
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you search for `NIX_PYTHONPATH` on the tracker you will find a few issues describing what it is for. In short, it is a `PATH` variable like `PYTHONPATH`, but instead of adding to `sys.path`, it adds with `site.addsitedir` so `.pth` are dealt with. It is implemented in a `sitecustomize.py` originally as a substitute for `PYTHONHOME`. It is being unset automatically when Python starts up so it does not leak. Note it also has issues, specifically regarding `sys.prefix`. Probably better would be to revert to `PYTHONHOME` for `python.withPackages`, but having a flag for deciding whether it should be unset (default is yes) or not. `NIX_PYHONPATH` could still be used during the build process as that one seems most fit for it.

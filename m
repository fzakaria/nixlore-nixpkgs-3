From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Tue, 05 Jan 2016 22:44:16 +0000
Message-ID: <12141.c169158235@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169158235
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly the difference between PYTHONPATH working and sys.path not is that PYTHONPATH processes .pth-files, which do include information about namespace packages. I'll, try to populate sys.path using site.addsitedir next (it should process pth-files).

Update: Simply replacing sys.path mutation with site.addsitedir in buildout generated scripts did not fix buildout generated Plone. Initially all packages modules are found (similarly to when using PYTHONPATH), but zope.configuration / z3c.autoinclude fails to find packages – something I initially expected to be setuptools issue, but haven't find an existing issue about it yet.

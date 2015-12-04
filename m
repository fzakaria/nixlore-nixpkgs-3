From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Fri, 04 Dec 2015 07:26:38 +0000
Message-ID: <11086.c161897724@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-161897724
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm running into issues with cyclic import I did not have before internal wheel usage.

For example, with https://gist.github.com/datakurre/60155accd3c9be123f10#file-default-nix

I get

```
Copying plone.app.controlpanel.egg-info to build/bdist.macosx-10.7-x86_64/wheel/plone.app.controlpanel-3.0.3-py2.7.egg-info
Installing build/bdist.macosx-10.7-x86_64/wheel/plone.app.controlpanel-3.0.3-py2.7-nspkg.pth
running install_scripts
creating build/bdist.macosx-10.7-x86_64/wheel/plone.app.controlpanel-3.0.3.dist-info/WHEEL
installing
/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-plone.app.controlpanel-3.0.3.drv-0/plone.app.controlpanel-3.0.3/dist /private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-python2.7-plone.app.controlpanel-3.0.3.drv-0/plone.app.controlpanel-3.0.3
Ignoring indexes: https://pypi.python.org/simple
Processing ./plone.app.controlpanel-3.0.3-py2-none-any.whl
Collecting Products.CMFPlone (from plone.app.controlpanel==3.0.3)
  Could not find a version that satisfies the requirement Products.CMFPlone (from plone.app.controlpanel==3.0.3) (from versions: )
No matching distribution found for Products.CMFPlone (from plone.app.controlpanel==3.0.3)
builder for ‘/nix/store/dckn5ij1wh8nx2hin0rm9b70sam05dgw-python2.7-plone.app.controlpanel-3.0.3.drv’ failed with exit code 1
```

because I've removed CMFPlone from plone.app.controlpanel propagated build inputs to avoid cyclic dependencies.

Any tips, how should I fix cyclic dependencies now?

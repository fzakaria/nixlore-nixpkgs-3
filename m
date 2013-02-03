From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Sun, 03 Feb 2013 10:34:06 +0000
Message-ID: <283.c13045103@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-13045103
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can start an instance now using this env, although there is something weird happening. I need to add the following paths to the list in ./bin/instance:

```
    '/home/goibhniu/Projects/Haxoring/Plone/plonenixtest/eggs/plone.recipe.zope2instance-4.2.8-py2.7.egg',
    '/home/goibhniu/Projects/Haxoring/Plone/plonenixtest/eggs/zc.recipe.egg-1.3.2-py2.7.egg',
    '/nix/store/hi1f1j8y92acli04ar726xq36za50m54-python-setuptools-0.6c11/lib/python2.7/site-packages/setuptools-0.6c11-py2.7.egg',
    '/nix/store/n0apg8vlqcd6hwdl76nd4p1c8yzjcrij-python-buildout-1.7.0/lib/python2.7/site-packages/zc.buildout-1.7.0-py2.7.egg',
```

otherwise it fails to import plone.recipe.zope2instance.ctl

The eggdeps listing seems to not be entirely complete either, 91 extra packages are installed by buildout (compared to about 300 with a normal buildout). These additional packages don't appear in the output of eggdeps. Perhaps dumppickedversions would do the job for plone. I'll try that out.

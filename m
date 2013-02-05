From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Tue, 05 Feb 2013 21:01:35 +0000
Message-ID: <283.c13151574@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-13151574
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipzope works nicely, but I still can't figure out how to get ./bin/instance or zopepy to have a sane environment. There is a simple/ugly workaround though. Add a new section to the buildout config, install it with buildout and then use it to run the runzope installed in the nix profile:

```
[nixpy]
recipe = zc.recipe.egg
eggs = ${instance:eggs}
interpreter = instance-py
```

The equivalent to `instance fg` is:
 `$ ./bin/instance-py `which .runzope-wrapped` -C parts/instance/etc/zope.conf  -X debug-mode=on`

This allows development packages to be managed by buildout in the local development environment in a pretty familiar way to Plone developers, yet to get everything else from the nix store. I'll close this ticket now, commit the generated Plone packages and provide some documentation for it in the wiki.

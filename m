From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plone2nix.py, and generating expressions for other large python programs
Date: Mon, 28 Jan 2013 03:06:31 +0000
Message-ID: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @garbas actually mentioned this earlier (at the Plone Sprint in Munich yesterday), and it follows on from other discussions with @chaoflow, but I only realized it just now...

for the generated plonePackages expression (garbas/python2nix) perhaps we can forget about the inter-dependencies of the packages (including circular dependencies) altogether (--no-deps):

```
installCommand = ''
      easy_install --always-unzip --no-deps --prefix="$out" .
    '';
```

The packages would then be pretty useless outside of plonePackages, but simpler to maintain. For required build time libraries, we should also be able to use a set of buildInputs for the whole collection of plonePackages.

The plone expression would take all those packages as propagatedBuildInputs and then run buildout in that environment. By adding an overrideable buildout config we could re-use the same environment for separate zeo and plone deployments, as well as dev environments (in a nice, familiar way to plone devs too!).

I'm not sure how to convince buildout to accept and use packages in PYTHONPATH yet, but we could always patch it to take out the part that clears PYTHONPATH, if need be.

I believe that python2nix.py very nearly does set all the correct propagatedBuildInputs for each python package, although I presume that the best eggdeps can do is recognize dependencies explicitly set in the setup.py of each package, which may not be complete, and there's also the problem of circular deps. Both of these would require some manual tweaking of the generated expression.

We could gradually extract the more general purpose packages into pythonPackages, setting the correct propagatedBuildInputs and anyway, we'll want to re-use the existing expressions e.g. lxml where possible. I guess we just need to add a list of them to a plone2nix script which allows it to skip generating the expressions for them, but does add them to the propagatedBuildInputs for the plone expression itself.

I think that newer versions of disutils2 will also be able to give us the license info for the metadata fields, otherwise we could use the DOAP file for each project on pypi to fill in the homepage, description and license fields.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283

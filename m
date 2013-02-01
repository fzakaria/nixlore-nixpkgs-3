From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Fri, 01 Feb 2013 00:02:05 +0000
Message-ID: <283.c12973626@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-12973626
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you can install all the dependencies for a plone instance now. With the patched buildout, I think you can also run buildout in that environment and it should recognize the installed packages, and just build the usual scripts for running the instance etc. That does need to be verified though.

Here's what I have in my ~/.nixpkgs/config.nix (copied from @chaoflow's skel):

```
{  packageOverrides = pkgs: {
    envPythonPlonedev = pkgs.buildEnv {
      name = "env-python-plonedev-1.0";
      ignoreCollisions = true;
      paths = with pkgs; [
        cyrus_sasl
        db4
        groff
        gcc
        libxml2
        libxslt
        openssh
        openssl
        python27Full
        python27Packages.buildout
        python27Packages.distutils2
        python27Packages.ipython
        python27Packages.recursivePthLoader
        python27Packages.lxml
        python27Packages.virtualenv 
      ] ++ (lib.filter (v: (v.type or null) == "derivation")
                       (lib.attrValues plone42Packages));
    };
  };
} 
```

I think we just need the python/plone stuff (and not all of it). I'm tempted to add the plone.nix we have so far to pkgs/development/web/plone/default.nix it seems to be useful already.

Once we can get a buildout working nicely, perhaps then it would be good to polish up the nix expressions a bit, add some metadata etc. We could use a whitelist for the packages which get the dependencies right too.

I was wondering what happens when we have packages which do have proper dependencies, and the corresponding .pth files ... then when we want to have development versions of the same packages managed by e.g. mr.developer in buildout, I suspect we'll end up with the paths for both in sys.path. I'm not really sure though. What I'm thinking is that we may actually want to have everything installed with --no-deps, for development. I know @chaoflow has some nice setups for working with development packages in nix, so perhaps this is irrelevant.

From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Sun, 20 Jan 2013 09:55:22 +0000
Message-ID: <66.c12468278@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12468278
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.nix:

```
{
  packageOverrides = pkgs: {
    envPythonPlonedev = pkgs.buildEnv {
      name = "env-python-plonedev-1.0";
      ignoreCollisions = true;
      paths = with pkgs; [
        cyrus_sasl
        db4
        groff
        libxml2
        libxslt
        openssh
        openssl
        python27Full
        python27Packages.buildout
        python27Packages.distutils2
        python27Packages.eggdeps
        python27Packages.ipython
        python27Packages.recursivePthLoader
        python27Packages.lxml
        python27Packages.mrbob 
        python27Packages.sphinx 
        python27Packages.zodb3
        python27Packages.virtualenv 
      ];
    };
  };
} 
```

To install it into my profile:

```
nix-env -p /nix/var/nix/profiles/plone -iA envPythonPlonedev -f /path/to/NixOS/nixpkgs/pkgs/top-level/all-packages.nix
```

And I use a little profile activation script:

```
PROFILE=plone
export PATH=/nix/var/nix/profiles/$PROFILE/bin:$PATH
export PYTHONPATH=/nix/var/nix/profiles/$PROFILE/lib/python2.7/site-packages
```

It seems to be working really well. I also pin the versions in the buildout.cfg so that it uses the eggs from the profile (otherwise it complains about version conflicts) but then it is happy.

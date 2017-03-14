From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Tue, 14 Mar 2017 10:17:17 +0000
Message-ID: <23855.c286378452@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-286378452
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating an environment fails because of a collision as you mentioned:
```
$ nix-shell -p 'python2.withPackages(ps: with ps; [notebook])' -I nixpkgs=.
these derivations will be built:
  /nix/store/caa2w3vx83imyl0jz1azwib444lzp9s9-python-2.7.13-env.drv
building path(s) ‘/nix/store/xvramw3q56h1jgi8m0r9wb20laadx76r-python-2.7.13-env’
collision between `/nix/store/dk6sbn8032p8b6vfxrs1p08ggb6sfgfg-python2.7-backports.ssl_match_hostname-3.5.0.1/lib/python2.7/site-packages/backports/__init__.py' and `/nix/store/as2lqqk8xx28nwx58ab7vsw3h4zhd38f-python2.7-backports.shutil_get_terminal_size-1.0.0/lib/python2.7/site-packages/backports/__init__.py'
builder for ‘/nix/store/caa2w3vx83imyl0jz1azwib444lzp9s9-python-2.7.13-env.drv’ failed with exit code 25
error: build of ‘/nix/store/caa2w3vx83imyl0jz1azwib444lzp9s9-python-2.7.13-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
Ignoring collisions or setting a priority for one of the backport packages doesn't help either.

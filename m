From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django.gis: cannot use GDAL in python project
Date: Tue, 17 Dec 2019 08:35:15 +0000
Message-ID: <64451.c566439297@nixpkgs.nixlore.dev>
In-Reply-To: <64451@nixpkgs.nixlore.dev>
References: <64451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64451#issuecomment-566439297
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Sorry I only see this issue now. I hope that my answer is not too late and can still be usefull.

In nixpkgs, django's gdal support is optional in order to limit the closure size when using django.

To use gdal support, you need to override django (locally or globally) and use the `useGdal` parameter set to true:

```bash
nix-shell -p 'python3.withPackages (ps: [ (ps.django.override { withGdal = true; }) ps.ipython])' --command ipython
Python 3.7.5 (default, Oct 14 2019, 23:08:55) 
Type 'copyright', 'credits' or 'license' for more information
IPython 7.6.1 -- An enhanced Interactive Python. Type '?' for help.

In [1]: import django.contrib.gis.gdal                                         

In [2]:  
```

If you do the same without the override, the import will fail.

The override is available for all supported django versions.

From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Tue, 14 Feb 2023 00:35:58 +0000
Message-ID: <23438.c1428920896@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-1428920896
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 more packages that seem to have the same issue: 
- docker
- numpy
- toolz

Background:
I was trying to install the pypi docker package and running into the issue that it wasn't found when trying to import.  Eventually ended up here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#environment-defined-in-etcnixosconfigurationnix-environment-defined-in-etcnixosconfigurationnix.  Following those instructions, found that numpy and toolz weren't being found either, but finally noticed the collision message, which led me to this page's issue.   

As an not so convenient work around, I am able to run the python containing the right environment from: 
```
warning: collision between `/nix/store/wp58vaq76dahy2af1hnbqqld1cif7pkj-python3-3.10.8-env/bin/python' and `/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/bin/python'
```

Which leads to success: 
```
# /nix/store/wp58vaq76dahy2af1hnbqqld1cif7pkj-python3-3.10.8-env/bin/python
Python 3.10.8 (main, Oct 11 2022, 11:35:05) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import numpy
>>> import docker
```

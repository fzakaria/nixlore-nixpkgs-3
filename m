From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Fri, 16 Sep 2016 16:35:34 +0000
Message-ID: <17749.c247647375@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-247647375
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RonnyPfannschmidt As I've said it should be in 16.09 already but just to be sure I checked:

```
 nixpkgs git:(release-16.09) ✗ nix-build -A pythonPackages.tox
/nix/store/d1ri3241dnyl17hk2rqcbp3s5s740ng2-python2.7-tox-2.3.1
 nixpkgs git:(release-16.09) ✗ cat result/bin/tox
#! /nix/store/migghb7advw9a6hxi3vhyw2kyyxlyihx-bash-4.3-p46/bin/bash -e
export PATH=/nix/store/1940biik22bz5kc5fv1mnd2nzhc58k6m-python-2.7.12/bin:/nix/store/d1ri3241dnyl17hk2rqcbp3s5s740ng2-python2.7-tox-2.3.1/bin:/nix/store/agx8kbmp982gcbqcsxx3iy4s1n52z8pb-python2.7-setuptools-26.1.1/bin:/nix/store/x32przfwf4cl3wgybm2dpr5dvx588wp9-python2.7-virtualenv-15.0.3/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/d1ri3241dnyl17hk2rqcbp3s5s740ng2-python2.7-tox-2.3.1/bin/.tox-wrapped "${extraFlagsArray[@]}" "$@"
 nixpkgs git:(release-16.09) ✗ 
```

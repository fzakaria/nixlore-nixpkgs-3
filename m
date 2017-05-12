From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Fri, 12 May 2017 07:58:27 +0000
Message-ID: <3134.c301010353@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-301010353
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem seem to have reappeared, starter templates are wrapped again:

```
$ cat $(nix-build -A python3Packages.django)/lib/python3.5/site-packages/django/conf/project_template/manage.py-tpl
#! /nix/store/wsz11sx18n85if6gp50m870rypgavwpd-bash-4.4-p12/bin/bash -e
export PATH=/nix/store/ngfvnb22lh72z8prslmfdd2aiis5z08p-python3-3.5.3/bin:/nix/store/78p57dqgrlhhw66a7gxr1g353sy1r5ym-python3.5-Django-1.11.1/bin:/nix/store/lgp0b40bjmqwrndr6f6s2h8lr77w6y1d-python3.5-setuptools-30.2.0/bin${PATH:+:}$PATH
exec -a "$0" "/nix/store/78p57dqgrlhhw66a7gxr1g353sy1r5ym-python3.5-Django-1.11.1/lib/python3.5/site-packages/django/conf/project_template/.manage.py-tpl-wrapped"  "${extraFlagsArray[@]}" "$@"
```

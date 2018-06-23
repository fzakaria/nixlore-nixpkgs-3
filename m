From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypyPackages scripts are missing PYTHONPATH entries
Date: Sat, 23 Jun 2018 22:42:25 +0000
Message-ID: <15297.c399715260@nixpkgs.nixlore.dev>
In-Reply-To: <15297@nixpkgs.nixlore.dev>
References: <15297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15297#issuecomment-399715260
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think not:
```
Traceback (most recent call last):
  File "/nix/store/56zch2rmc4apz5r0lmlpgl4y1whrbww8-pypy5.10-pbr-4.0.2/bin/.pbr-wrapped", line 8, in <module>
    from pbr.cmd.main import main
ImportError: No module named pbr

```
and the wrapping for the executable:
```

#! /nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash -e
export PATH='/nix/store/wwwzb58bc72xgl4i0b986q1bsd7hs2vd-pypy-5.10.0/bin:/nix/store/56zch2rmc4apz5r0lmlpgl4y1whrbww8-pypy5.10-pbr-4.0.2/bin:/nix/store/92n6a59kpzw0kp1gw0w45a3qxjpraynv-pypy5.10-setuptools-39.0.1/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/56zch2rmc4apz5r0lmlpgl4y1whrbww8-pypy5.10-pbr-4.0.2/bin/.pbr-wrapped"  "${extraFlagsArray[@]}" "$@"

```
It was too long ago for me to remember much, but I assume there should be something about PYTHONPATH on the wrapping that is missing to tell the executable where to look for the pbr site package?

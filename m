From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Fri, 16 Sep 2016 16:47:36 +0000
Message-ID: <17749.c247650084@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-247650084
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git branch
  gnome-online-account-wrapGAppsHook
  gnome-onlineaccoutns-use-wrapGAppsHook
* master
  nixos-unstable
  nixpkgs-unstable
  release-16.03
  wrapGAppsHook
$ nix-build . -A pythonPackages.tox
/nix/store/bm5hyq5rhhrjrs85alai3gph1kq1yb53-python2.7-tox-2.3.1
$ cat result/bin/tox
#! /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46/bin/bash -e
export PATH=/nix/store/hdny4a03ys50hh56k6z1w3z8sl0hf2ym-python-2.7.12/bin:/nix/store/bm5hyq5rhhrjrs85alai3gph1kq1yb53-python2.7-tox-2.3.1/bin:/nix/store/p5n1lbm3rs3d4bkpq249fg5rs2iw8kp2-python2.7-setuptools-26.1.1/bin:/nix/store/yk4qqqxq91gjd7jp2i114dywh1f2xfaw-python2.7-virtualenv-15.0.3/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/bm5hyq5rhhrjrs85alai3gph1kq1yb53-python2.7-tox-2.3.1/bin/.tox-wrapped "${extraFlagsArray[@]}" "$@"
$ git describe
16.09-beta-944-ga0b643e
```

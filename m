From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Wed, 13 Dec 2017 14:06:13 +0000
Message-ID: <32602.c351400645@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351400645
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so many broken packages ... is it possible with nox-review pr to check for all packages which broke due to the pr?

`nox-review` computes what needs to be rebuild and then builds it. You could use `niff` to just check what packages need to be rebuild. Its in Nixpkgs.
https://github.com/FRidh/niff

> a lot of issues due to argparse, not sure why this happens though.

A lot of (older) packages have an `install_requires` on `argparse`, even though `argparse` is part of stdlib in 2.7+. We typically patch that dependency out.

>  i would really fix the packages but moving them one-by-one to development/python-modules is quite some effort to go through

Absolutely. Many of the packages you touch haven't been used in a while. It may therefore also be wise to evaluate whether they could instead be dropped.


I would prefer to move this whole `openstack` stuff out into an overlay. Its a pain to maintain, and its presence puts a burden on others that are contributing as well.

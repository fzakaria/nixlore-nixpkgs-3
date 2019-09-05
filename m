From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Thu, 05 Sep 2019 02:33:11 +0000
Message-ID: <67423.c528169987@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-528169987
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc I'm not sure, but it seems to me that jupyterlab isn't meant to be used as a python package at all. So this PR now just moves it out of the python package set to `pkgs.jupyterlab`. I guess there's still the problem of the implicit python path thing when you set python packages in `buildInputs` (this is what you mean right?), but I think the fact that `buildInputs` can be used for python packages is bad design anyways, and I'd prefer people use `pythonPath = ...` or `python.withPackages` instead, then the `PYTHONPATH` problem shouldn't occur either (because you'd use `buildInputs = [ jupyterlab (python.withPackages ...) ]` which shouldn't conflate different versions).

I'm no python expert though, let me know if I got something mixed up. And feel free to demonstrate your approach if you feel like it fits in nixpkgs, I'm not quite sure myself what this entails.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Mon, 15 May 2017 06:31:31 +0000
Message-ID: <25752.c301387683@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-301387683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use pypi2nix to generate nix python packages skeletons.

@nlewo how about using pypi2nix for this entirely? How do you use these packages? Do you import the Python modules, or are they more like applications? And what about keeping it out of Nixpkgs but use it e.g. as an overlay?

> A lot of dependencies needs to be updated. This will temporary
breaks other openstack components (Neutron, Nova,...). Can we
just mark them as broken?

AFAIK they were broken already

> I needed to add specific version of already existing packages. In
particular, the version 2.12.5 of pythonPackages.requests. This is
required by oslo.policy: oslo.policy requires
requests!=2.12.2,!=2.13.0,>=2.10.0. But to avoid conflict, I also
add to use this modules version as a dependency of some other
packages, such as sphinx. I then introduce a new version of
sphinx. I added the suffix _openstack-ocata to all of this kind of
packages. Is it ok to add these kind of dependencies?

Let's not do this in `python-packages.nix`. We've been trying real hard to have just a single version of each package. Again, I think it may be better to use an overlay instead.

> What about python version? At this moment, I only used python
2.7. I don't plan to run Keystone with python 3.x so I don't need
its dependencies to work with python3.x.
Could I disable them for python3?

If you're going to maintain these expressions, then that is your choice. But if you're not going to support 2 or 3, be explicit about it.

> Python package hacking needs really strict dependencies. I had
to add them especially for this package.

How come they're so strict? Is it because the developers just use something like pip freeze, or is it because they depend on packages that changed API?

> Several checkPhase are disabled because there is still a circular
import problem that I plan to solve.

if its documented :+1:

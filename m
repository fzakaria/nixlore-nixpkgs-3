From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 23:46:16 +0000
Message-ID: <31080.c341276409@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341276409
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to know I wasn't first who discovered this issue! So, there are 2 issues here:

1. Patch .pyc to refer to /nix/store paths instead of build paths. As far as I see `co_filename` is manipulated in `modulefinder` library. I haven't found other usecases, still it's good as a general cleanup.

2. Collision for namepsace modules. There is a trivial fix, which I've posted above, that patches namespace package so it a) doesn't provide .pyc for namespace `__init__` and b) ensures `__init__.py` won't collide with other namespace packages. We better not provide .pyc file here, but rather generate all missing .pyc in `buildEnv.postBuild`. 

@FRidh but I see you marked problem 2 as "wontfix" in a linked issue. What do you think about my solution? This is kind of collision that can be solved at distro level.

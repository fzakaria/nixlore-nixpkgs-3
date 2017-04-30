From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: support python2
Date: Sun, 30 Apr 2017 15:10:30 +0000
Message-ID: <25261.c298237718@nixpkgs.nixlore.dev>
In-Reply-To: <25261@nixpkgs.nixlore.dev>
References: <25261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298237718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can discuss having a `ipython = if isPy27 then ipython_5 else ipython_6;` instead of overriding the attribute (e.g. through an overlay) but in any case the expression for 5 has to be in a separate file as is common in the Nixpkgs repo.

> This is an option, but it is suboptimal because packages dependent on ipython will not be built and tested under Python 2.7, and because it is a job of each of python*Packages to provide a consistent set of packages: 

Only dependents of `ipython` are the kernel `ipykernel` and some other Jupyter packages. The next version of the notebook is going to drop 2.7 support. 

> if their versions in python2Packages must be different from their versions in python3Packages, so be it.

Sure, but by adding a different version you create a whole new tree with potential issues.

>  but it is better for the user and currently fulfills the intended quality of python2Packages and python3Packages.

That I agree. We can see for now how it goes with multiple versions.

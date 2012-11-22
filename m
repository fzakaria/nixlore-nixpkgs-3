From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 22 Nov 2012 23:59:22 +0000
Message-ID: <185.c10647395@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10647395
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another look at the branches and did some testing:
- py/pth-recursive: depends on pth-create but we don't need to worry about it now, it can easily be added later without any repercussions. This is the part which needs some further testing to be sure it behaves correctly. The pth files created by py/pth-create include the dependencies in the order they appear in propagatedBuildInputs. I think this isn't a problem, but worth a mention.
- py/pth-create: this creates the correct .pth files regardless of whether --no-deps is set or not. It adds paths to the python modules in propagatedBuildInputs. The easy_install.pth file which is created by easy_install only includes the egg for the package itself, and it does so with or without the --no-deps option.

Now that I think about it more, having a buildPythonPkgWithoutDeps variant is more explicit, and for package builders it is helpful to display the easy_install error that it has failed to satisfy a particular dependency. That error would never appear if --no-deps is the default. 
- offline distutils: I still think the distutils patch is generally useful, are there any concerns about that?

From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 23 Nov 2012 07:36:18 +0000
Message-ID: <185.c10651332@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10651332
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cillianderoiste notifications@github.com writes:

> I had another look at the branches and did some testing:
> - py/pth-recursive: depends on pth-create but we don't need to worry
>   about it now, it can easily be added later without any repercussions.
>   This is the part which needs some further testing to be sure it
>   behaves correctly. The pth files created by py/pth-create include the
>   dependencies in the order they appear in propagatedBuildInputs. I
>   think this isn't a problem, but worth a mention.

I agree, pth-recursive is step two, but we could do step one and two together

> - py/pth-create: this creates the correct .pth files regardless of
>   whether --no-deps is set or not. It adds paths to the python modules
>   in propagatedBuildInputs. The easy_install.pth file which is created
>   by easy_install only includes the egg for the package itself, and it
>   does so with or without the --no-deps option.

To clarify a bit more, pth-create is non-invasive in that it does not
change the current dependency management. It only adds the pth files
which result in nix being able to detect runtime dependencies.

> Now that I think about it more, having a buildPythonPkgWithoutDeps
> variant is more explicit, and for package builders it is helpful to
> display the easy_install error that it has failed to satisfy a
> particular dependency. That error would never appear if --no-deps is
> the default.

I agree, it's great that pth files are created both ways, but in general
we do want to know whether easy_install could find all dependencies,
therefore by default without "--no-deps" and a second builder with
"--no-deps".

> - offline distutils: I still think the distutils patch is generally
>   useful, are there any concerns about that?

From what I heard so far, I also think we should get it in, one way or
the other. Do we want this only for module installation (to prevent
downloads during build) or should an installed python have downloads
disabled by default (to protect the store)?

It is possible to run easy_install with '--prefix', that's what we use
also in buildPythonPkg. I have a feeling that we break that with the
current distutils patch.

I think we should create offlineDistutils as a module and include that
during module installation to prevent cross platform that downloads
happen during build.

To prevent easy_install to install things into the store is (should be)
handled by having the store read-only. In case somebody decides to have
the store writeable, SHe might be of wonky sanity, but nevertheless
actually want things to be installed there.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC

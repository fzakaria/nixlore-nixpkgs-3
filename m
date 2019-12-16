From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:27:22 +0000
Message-ID: <75757.c566084108@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566084108
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zimbatm there are some parts in the various interpreters that can be factored out. These parts have grown over time so now it makes sense. That's out of scope of this PR though.
> 
> I think it is hard to decide on whether we should protect our users (by writing a `_manylinux.py` with `False`) or not. Environment variables give freedom, but they always leak.
>If we claim compatibility, all that happens is that when users use a manylinux wheel, it will fail during runtime. When building wheels there is no issue actually; in order to have them manylinux compatible you use the auditwheel utility which will notice it is not compatible and fail as it should.

What am I missing here?

I've seen a few build-time errors (due to missing many linux deps) while we were working on this. Since you have to patch the binaries (for example with the `autoPatchElfHook`) it will be pretty obvious if there are some library dependencies that were not provided. And of course you only will know if that works if you try to run the application. That is no different from current python packaging. You always have to execute the code and/or run tests to see if it works or just builds. (As with all/most other programming languages…)

An alternative approach would probably to provide a tailor made `_manylinux.py` with the manyLinuxPackages that pip then picks up during installation to figure out if manylinux is supported. I am not sure how much effort that would require and if it could work without patching pip (expressions). Idea?

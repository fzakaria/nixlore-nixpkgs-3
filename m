From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:16:40 +0000
Message-ID: <75757.c566079633@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566079633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm there are some parts in the various interpreters that can be factored out. These parts have grown over time so now it makes sense. That's out of scope of this PR though.

I think it is hard to decide on whether we should protect our users (by writing a `_manylinux.py` with `False`) or not. Environment variables give freedom, but they always leak. If we claim compatibility, all that happens is that when users use a manylinux wheel, it will fail during runtime. When building wheels there is no issue actually; in order to have them manylinux compatible you use the auditwheel utility which will notice it is not compatible and fail as it should.

All in all, I am leaning now more to removing `_manylinux.py` again. It makes sense when only dealing with pure builds (but we don't really need the info then either), but with impure it's harder, and at that point users are on their own anyway, so let's not hinder them.

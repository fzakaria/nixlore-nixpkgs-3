From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Fri, 19 Jan 2018 14:02:55 +0000
Message-ID: <33940.c358974217@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358974217
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it allow different systems to be in different profiles (i.e. not `system`)?

Yes.

> Is it easy to use SLNOS with Nixpkgs master for simple packages? (Alternatively: will patches for that be accepted?)

Well, SLNOS/pkgs is mostly nixpkgs with heavy use of use-flags (#12877, see my comments there, the impl is slightly different now, though) and occasional bunch of patches from Triton.
So, probably. When SLNOS/pkgs needs something essential to keep being compatible with nixpkgs (like #33057) I try really hard to push it in (thanks @vcunat, again).

> Because I run a system of custom bootscripts, sinit and really weird way of launching stuff like `agetty`;

Right. We stole most of this part of SLNOS from your mails to "nix-devel", to be honest.

> I want Nixpkgs master branch for packages, and I want stuff like CUPS launcher from something Nix-based, and SLNOS sounds like a better service-set upstream for my needs.

Honestly, its not. Yet. But we are working on it and that part is the part we plan to make public first unless nixpkgs rejects something very essential to SLNOS that would make it very hard to merge them in the meantime.

That said, nixpkgs being BSD (i.e. lack of pressure to publish modifications), our internal policies, and my lack of time make it very hard to push SLNOS patches into public --- the fact which I regret daily.

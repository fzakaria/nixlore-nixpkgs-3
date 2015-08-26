From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Wed, 26 Aug 2015 20:21:48 +0000
Message-ID: <6227.c135159565@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-135159565
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you simply let the shell pick up the path with a wrapper?

On Wed, Aug 26, 2015 at 2:36 PM Vladimír Čunát notifications@github.com
wrote:

> A very related question: I want to patch some scripts to pick up the
> interpreter from $PATH (TeX scripts for #287
> https://github.com/NixOS/nixpkgs/issues/287). From this it seems I have
> to make them depend on ${coreutils}/bin/env; I'd like to avoid that. Do
> you know a way? I would just leave it with /usr/bin/env, but that
> wouldn't work for builds using TeX...
> 
> The reason is that I want to share about a gigabyte of paths among all
> platforms and stdenvs (by putting them into fixed-output derivations).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-134987502.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 08 Oct 2014 15:59:50 +0000
Message-ID: <3661.c58381431@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58381431
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check branch broken-stuff on copumpkin/nixpkgs for the general gist of it. Not remotely ready for people to use yet (doesn't even build without some modifications I haven't pushed yet), but it's far more pure than what we have so far and almost works. Main issues I want to address:

1) a couple of instances of executable impurity remain in the final stdenv that I need to investigate
2) impure system library and framework binaries! Libsystem, dyld, CoreFoundation, and the like. I have deterministic headers for them in the store but not the binaries themselves yet. Some might be possible to build ourselves, others might forever stay impure, others we might be able to use things like opencflite for.
3) unfree bootstrap steps. I currently use fetchadc for an early bootstrap stage, which requires an Apple ID. This prevents hydra from doing anything with any stage (even though the final stdenv is free) and makes me somewhat unhappy. On the other hand most Mac users need an Apple ID anyway to get the dev tools so it might not be too onerous of a need. I'd still like to get rid of it or reduce the need for it over time though.

We're hanging out in #nix-Darwin in freenode if you want to join in :) keep in mind that it's mostly me (Joel did all the clang stdenv work that I'm building off of, of course) and I can usually put a couple of hours into it per day if I'm lucky, so pace isn't quite where I'd like it.

On cellphone so apologize for typos or other badness :)

> On Oct 8, 2014, at 11:34, wmertens notifications@github.com wrote:
> 
> Oh I thought this was the pure stdenv... Can you use more eyeballs? Where do you keep your branch?
> 
> —
> Reply to this email directly or view it on GitHub.

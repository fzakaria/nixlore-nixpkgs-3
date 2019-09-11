From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan and vulkan-headers are out of sync
Date: Wed, 11 Sep 2019 00:39:42 +0000
Message-ID: <67919.c530172181@nixpkgs.nixlore.dev>
In-Reply-To: <67919@nixpkgs.nixlore.dev>
References: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919#issuecomment-530172181
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ty primeos, cherry picking [e540073](https://github.com/NixOS/nixpkgs/commit/e54007370fafe4b0d50ce4f0b5dcfab34e80042d) worked for me as another person getting this issue from updating nixos-unstable channel. Btw alexameen I did not reproduce your error confused
>
> Just to elaborate on primeos' fix for anyone on nixos-unstable who is maybe less experienced with nix but wants to get back to building nixos-unstable asap:
>
> ```shell
> # Download patch file for e540073.
> $ curl -O https://github.com/NixOS/nixpkgs/commit/e54007370fafe4b0d50ce4f0b5dcfab34e80042d.patch
> 
> $ git clone https://github.com/NixOS/nixpkgs-channels
> $ cd nixpkgs-channels
> $ git am < ../e54007370fafe4b0d50ce4f0b5dcfab34e80042d.patch
> $ sudo nixos-rebuild build -I nixpkgs=. # or switch instead of build
> ```
>
> Which should be good enough until official nixos-unstable channel gets [e540073](https://github.com/NixOS/nixpkgs/commit/e54007370fafe4b0d50ce4f0b5dcfab34e80042d), and then these files/directories can be deleted.
>
> If you have no way to download the patch file (not even browser) but still have git, something like this should work after cloning nixpkgs-channels:
>
> ```shell
> $ git remote add main https://github.com/NixOS/nixpkgs
> $ git fetch main
> $ git cherry-pick -x e540073
> # Now build using -I like above.
> ```
Hey you're right, I did your patch on a minimal config and it worked correctly. The second set of failures I was experiencing after patching was (deceptively) unrelated bug for `renderdoc` which relies on `vulkan` AND some broken Android stuff.

When `renderdoc` continued to fail (having previously been failing from `vulkan`) I wrongly assumed that `vulkan` was still the root problem.

TL;DR Occam's Razor is a lie lol

I am sorry for any confusion.

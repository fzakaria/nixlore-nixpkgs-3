From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sat, 31 Aug 2019 18:39:10 +0000
Message-ID: <65399.c526855707@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-526855707
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And as far as I can tell from reading the Nix expression for it, the only thing it does aside from adding `wrapQtAppsHook` is configuring some debug flags based on an argument to the Qt package set. So I have some questions:
> 
>     1. Have I missed something that the custom deriver is doing?

No, but the custom deriver reserves the right to claim more behaviors in the future.

>     2. Is the per-set debug flag configuration something that can only be done by using a custom deriver...?
> 
>     3. Is the deriver approach more composable than the hook approach?
> 
>     4. Why is it called `mkDerivation` rather than something like `mkQtDerivation`? The difference between `stdenv.mkDerivation` and `mkDerivation` is non-obvious to someone who is reading a derivation expression without having also read the call site, and even then they still need to know that `qt5.mkDerivation` exists a priori.

The answer to all these questions is roughly, "Because the largest package set I'm familiar with in Nixpkgs is `haskellPackages`, and this is how it works." That's not a great answer, but I figure we could do worse than to imitate a large, mature set of packages. 

I'm open to switching to a hook-based architecture after NixOS 19.09. Whether we keep a custom deriver or switch to a hook, we should also start failing the build if the correct one isn't included.

From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Fri, 30 Aug 2019 06:00:09 +0000
Message-ID: <65399.c526469012@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-526469012
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 
> Using `stdenv.mkDerivation` with Qt applications has always been unsupported.

Why, though? The reasoning behind this doesn't seem to be documented anywhere that I can see, and I'm wondering what the benefit is versus using a hook. The manual merely says:
> `mkDerivation` is a wrapper around `stdenv.mkDerivation` which applies some Qt-specific settings. 

And as far as I can tell from reading the Nix expression for it, the only thing it does aside from adding `wrapQtAppsHook` is configuring some debug flags based on an argument to the Qt package set. So I have some questions:
1. Have I missed something that the custom deriver is doing?
2. Is the per-set debug flag configuration something that can only be done by using a custom deriver...?
3. Is the deriver approach more composable than the hook approach?
4. Why is it called `mkDerivation` rather than something like `mkQtDerivation`? The difference between `stdenv.mkDerivation` and `mkDerivation` is non-obvious to someone who is reading a derivation expression without having also read the call site, and even then they still need to know that `qt5.mkDerivation` exists a priori.

From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 18:54:43 +0000
Message-ID: <21243.rc96144931@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96144711@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96144711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96144931
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -62,37 +59,40 @@ the overlay, and add a symbolic link to it in the
> [...]
> -  foo = super.foo.override { ... };
> -  bar = import ./pkgs/bar {
> -    inherit (self) stdenv fetchurl;
> -    inherit (self) ninja crawl dwarf-fortress;
> +  boost = super.boost.override {
> +    python = self.python3;
> +  };
> +  rr = super.callPackage ./pkgs/rr {

Technically you could use both, but this would get some extra meaning in the futur (security-update branch), because `self.callPackage` goes twice through the `self` attribute evaluation.  The first one to resolve the `callPackage` function, and the second time to resolve the dependencies from `self` which are captured by the `callPackage` function.

Note that `self` is the same provided to all layers.  So using `self.callPackage` is for the moment identical to `super.callPackage`, except for this extra hop through the fix-point.

I documented it as functions should be taken from `super`, because they already capture `self` if they have to.

Also note that this way, we make it syntactically verifiable, as anything which comes around the dependencies uses `super`, and anything which is use to find dependencies uses `self`.

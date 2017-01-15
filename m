From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 23:27:27 +0000
Message-ID: <21243.rc96150901@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96144711@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96144711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96150901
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

```nix
self: super:

{
  callWithSelf = f: f self;
}
```

Any layer defined after could then do:

```nix
self: super:

{
  mySelfClone = super.callWithSelf (x: x);
}
```

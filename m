From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sun, 15 Jan 2017 19:02:47 +0000
Message-ID: <21243.rc96145081@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96144711@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96144711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96145081
X-GitHub-Login: aneeshusa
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

That sounds reasonable, but can you explain how functions already capture `self` if they need to? E.g. if I have an overlay that adds two new packages:
```
self: super: {
    # Let's say all deps are already in super,
    # so I can see this working with super.callPackages or self.callPackages
    foo = super.callPackage {};
    # But this depends on foo, which isn't in super
    bar = super.callPackage {}; 
}
```
How does the second `super.callPackage` get a reference to `foo` to provide to `bar`?

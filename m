From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Wed, 25 Mar 2015 17:54:31 +0000
Message-ID: <2530.c86148112@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-86148112
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we found out at some point that there's a difference between `pkgs.foo` and `pkgs.pkgs.foo` in the context of `packageOverrides = pkgs: { ... }`. The name `pkgs` refers to the package set without overrides applied, and the latter refers to the package set after overrides have been applied. Thus, it's important to distinguish which package set is used to resolve references. In the Haskell package set world, we usually call these two sets `self` and `super`.

After figuring all this out, I re-wrote my `~/.nixpkgs/config.nix` file to read:

```
{
  packageOverrides = super: let self = super.pkgs; in {
    ...
  };
}
```

Now, I can override a package like so:

```
rWrapper = super.rWrapper.override {
  packages = with self.rPackages; [ assertthat ];
};
```

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Wed, 29 Jun 2016 18:47:50 +0000
Message-ID: <10597.c229451349@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-229451349
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What some of you might be interested in is the following.

### Environment defined in separate `.nix` file

Say we have a `build.nix` with
```
with import <nixpkgs> {};
with python35Packages;

python.buildEnv.override rec {

  extraLibs = [ numpy scipy ipython ];
}
```
then you can install this into your profile with
```
nix-env -i -f build.nix
```
Now you have an interpreter with the packages that you added.

### Environment defined in `~/.nixpkgs/config.nix`

Define the environment
```
  packageOverrides = pkgs: with pkgs; {
    blogEnv = python35Packages.python.buildEnv.override {
      extraLibs = with python35Packages; [
        pelican
      ];
    };
  };
```
and install with
```
nix-env -iA nixos.blogEnv
```
Note that I'm using the attribute path here.

In https://github.com/NixOS/nixpkgs/pull/15804 a shorter notation for adding packages to a Python environment was introduced, so now we can also write
```
blogEnv = python35.withPackages (ps: [ps.pelican]);
```
### Limitations

As you might imagine there is one limitation here, and that's you can install only one environment at a time. You will notice the complaints about collisions when you try to install a second environment.

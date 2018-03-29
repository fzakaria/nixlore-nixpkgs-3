From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Thu, 29 Mar 2018 21:39:58 +0000
Message-ID: <38028.rc178188945@nixpkgs.nixlore.dev>
In-Reply-To: <38028.rc178158401@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.rc178158401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178188945
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2366,7 +2366,7 @@ with pkgs;
>  
>    freetds = callPackage ../development/libraries/freetds { };
>  
> -  frescobaldi = callPackage ../misc/frescobaldi {};
> +  frescobaldi = python3Packages.callPackage ../misc/frescobaldi {};

OK I just confirmed that overriding is possible in fact:

``` nix
# override.nix
with import ./. {};

frescobaldi.override {
  fetchFromGitHub = { ... }: "nothing-here-dude";
}
```

When running `nix-build override.nix` on my local `cleanup-frescobaldi` branch I get this:

```
these derivations will be built:
  /nix/store/dn1hpfw0f8lnak008wmmgdw9sd1jfal1-frescobaldi-3.0.0.drv
building '/nix/store/dn1hpfw0f8lnak008wmmgdw9sd1jfal1-frescobaldi-3.0.0.drv'...
unpacking sources
unpacking source archive nothing-here-dude
do not know how to unpack source archive nothing-here-dude
builder for '/nix/store/dn1hpfw0f8lnak008wmmgdw9sd1jfal1-frescobaldi-3.0.0.drv' failed with exit code 1
error: build of '/nix/store/dn1hpfw0f8lnak008wmmgdw9sd1jfal1-frescobaldi-3.0.0.drv' failed
```

This actually shows that I managed to override `fetchFromGitHub` and provoke a build failure in the override. So it seems that you can easily override its dependencies, right?

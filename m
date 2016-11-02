From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Was exercism dropped from nixpkgs?
Date: Wed, 02 Nov 2016 07:59:54 +0000
Message-ID: <19597.c257796440@nixpkgs.nixlore.dev>
In-Reply-To: <19597@nixpkgs.nixlore.dev>
References: <19597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-257796440
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a _Go_ programmer and I'm still trying to understand _Nix_ and _Nixpkgs_, but I would like to pack `exercism` because it is too boring to compile and install it manually.

I would love some directions here... 

##### What I have

###### pkgs/top-level/all-packages.nix

```
  ...

  exercism = callPackage ../applications/misc/exercism { };

  ...
```

###### pkgs/applications/misc/exercism/default.nix

```
{ stdenv, buildGoPackage, fetchFromGitHub }:


buildGoPackage rec {
  name    = "exercism-${version}";
  version = "2.3.0";

  goPackagePath = "github.com/exercism/cli";

  src = fetchFromGitHub {
    owner  = "exercism";
    repo   = "cli";
    rev    = "v${version}";
    sha256 = "1zhvvmsh5kw739kylk0bqj1wa6vjyahz43dlxdpv42h8gfiiksf5";
  };

}
```

##### Questions
1. It seems to work, but I don't know if this is the proper way to do it. Is it right? Suggestions?
2. The way it is, the package name comes out as `go1.7-exercism-2.3.0` instead of `exercism-2.3.0`. Is this name structure also used for executables or just for libraries?
3. To install it, I have to type `nix-env -iA exercism`. Is it possible to make it work with `nix-env -i exercism` ?

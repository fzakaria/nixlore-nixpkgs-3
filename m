From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: use leaveDotGit as input for the hash, i.e. rebuild if it changes
Date: Sat, 07 Mar 2015 20:15:15 +0000
Message-ID: <6700.c77707788@nixpkgs.nixlore.dev>
In-Reply-To: <6700@nixpkgs.nixlore.dev>
References: <6700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6700#issuecomment-77707788
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but that fetches it always anyway ( - which is good to know as a workaround).

I am meaning "fetchgit" as uses in derivations:
```
with import <nixpkgs> {};

pkgs.lib.overrideDerivation pkgs.awesome (attrs: {
  name = "awesome-git";

  src = fetchgit {
    name = "awesome-git";
    url = "git://github.com/awesomeWM/awesome.git";
    rev = "4636b111b444c874f1f5f41427f8f5d2a9bae556";
    sha256 = "1p2i8bazn7hi7c1dzhnbkxzfisyzaaqwhlwkfnpqszvc23i1w5bz";
    # Keep .git dir for `git describe` during build.
    leaveDotGit = true;
  };
})
```
The only way appears to be using this in the `name`. From the nix manual:

> For fixed-output derivations, on the other hand, the name of the output path only depends on the outputHash\* and name attributes, while all other attributes are ignored for the purpose of computing the output path. (The name attribute is included because it is part of the path.)

But because of limiting the `git fetch` to `depth 1` it's not possible for the build to properly use `git describe` anyway..

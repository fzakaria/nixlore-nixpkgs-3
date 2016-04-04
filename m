From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Mon, 04 Apr 2016 19:20:03 +0000
Message-ID: <14398.c205454537@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-205454537
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 

> Isn't all that's required to prevent self-references in the future to remove the `with pkgs` from `all-packages.nix`?

Technically yes, but `with pkgs` might also be convenient for non automated arguments.

For example, the following code:

``` nix
  foo_4 = callPackage ../path/to/foo { swig = swig2; };
  foo = foo_4;
```

should be changed into:

``` nix
  foo_4 = callPackage ../path/to/foo { swig = pkgs.swig2; };
  foo = self.foo_4;
```

but not into:

``` nix
  foo_4 = callPackage ../path/to/foo { swig = self.swig2; };
  foo = self.foo_4;
```

At least, if we are building dynamically against `swig2`, and not statically.

So removing `with pkgs` would imply that we have to explicit all the non-default arguments, to be taken from `pkgs`.

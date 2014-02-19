From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Wed, 19 Feb 2014 15:07:57 +0000
Message-ID: <1751.c35507817@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-35507817
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I wasn't aware of this command-not-found functionality. It seems Nix has that as well as a convention that packages like git create dummy programs for things like `gitk` which they _could_ build but don't due to configuration options.

Notes to self on how this works: there's a literal program `command-not-found`, e.g.

```
$ command-not-found mysql
The program ‘mysql’ is currently not installed. You can install it by typing:
  nix-env -i mysql
```

I notice it only gets used in bash, not /bin/sh, so I assume there's some bash hook for when a program is not found on the PATH.

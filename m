From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Fri, 09 Sep 2016 02:15:39 +0000
Message-ID: <18386.c245799400@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245799400
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, what do people think of the [libxml2 recipe](https://github.com/NixOS/nixpkgs/blob/d4eac0278ca188aa236b6a7f0fbb15f8ee4273d0/pkgs/development/libraries/libxml2/default.nix)?  I think that in order to make the native libxml2 derivation _not_ depend on crossSystem, we'll need to make major changes to it.  The `crossAttrs` mechanism alone is not powerful enough to do what we want to do in the libxml2 recipe.  It looks like the author of that recipe wants to set `supportPython` to false when we are cross-compiling libxml2, but they did it wrong,  so whenever `crossSystem` is specified, the native derivation of libxml2 ends up having `supportPython` equal to false, which causes needless rebuilding (and possible breakage) of a lot of native packages.

Perhaps I need to make a function in the libxml2 recipe that takes a boolean argument indicating whether we are cross-compiling or not, and then I would make the derivation like this:

```
stdenv.mkDerivation (libxml2Attrs false) // { crossAttrs = (libxml2Attrs true); }
```

Alternatively, we could make a new version of `mkDerivation` that helps support cases like this, which are probably quite common.

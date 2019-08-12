From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 04:15:16 +0000
Message-ID: <66469.rc312776585@nixpkgs.nixlore.dev>
In-Reply-To: <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.patch.d792c84f3516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312776585
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -1,36 +1,39 @@
> [...]
>  }:
>  
>  with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "blackmagic-${version}";
> -  version = "1.6.1";
> +  version = "2019-07-28";

A minor version nit:

Normally, I try to keep the latest stable version number included in the `version` string, as well as the number of commits since that tag, and the git hash, rather than using the date. Nix will look at `version` in order to determine if e.g. `nix-env -u` needs to upgrade a package. (Check out `builtins.compareVersions` for more.)

The format I use is described by [the liburing expression](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/liburing/default.nix), basically (this same convention is used for `nixUnstable`, as well.) This is mostly to make the versioning a little more robust in case you need to, say, do two updates in one day (because someone reports a regression, or upstream fixes something important you report after pushing, etc. This is rare, though)

It might be better, in this case, though, to match the convention upstream sets in their makefiles with `git describe`. Yet this includes the `v` character, which is inappropriate. So, I would suggest something like this, then:

```nix
stdenv.mkDerivation rec {
  name = "blackmagic-${version}";
  # version is given by `git describe --always`.
  # note: do not include starting letter 'v' in the string!
  version = "1.6.1-311-gfbf1963";

  ...

  postPatch = ''
    --replace '$(shell git describe --always --dirty)' 'v${version}'
  '';
}
```

That is: just eliminate `firmwareVersion`, and put the 'v' character in the `postPatch` phase.

I think this makes things a little nicer but I wouldn't hold things up on it. (I don't know how others feel about e.g. dates as commits, but I know we have a lot of every-possible-thing-you-can-imagine laying around...)

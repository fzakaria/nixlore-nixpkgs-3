From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Tue, 28 Apr 2020 14:40:16 +0000
Message-ID: <86070.rc416669046@nixpkgs.nixlore.dev>
In-Reply-To: <86070.rc415919776@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.rc415919776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r416669046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitin/default.nix b/pkgs/applications/version-management/git-and-tools/gitin/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libgit2 }:
> +
> +let
> +  libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {

OK, that's acceptable. But, considering the fact we have now more then 1 package requiring this particular version of libgit2, I think it'd be proper to move it into `all-packages.nix` with an `overrideAttrs` just like here and in `gitaly/default.nix`.

If you do that, I'd make the PR have these commits:

```
maintainers: add kimat
libgit2_0_27: init at 0.27
gitaly: use ligit2 from all-packages.nix
gitin: init at 0.2.3
```

And, also make sure that the build of `gitaly` doesn't change **at all** - meaning you run `nix-build -A gitaly` (or whatever) and you get the binary from cache.nixos.org.

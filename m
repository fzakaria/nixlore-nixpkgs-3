From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Mon, 27 Apr 2020 15:38:55 +0000
Message-ID: <86070.rc415921164@nixpkgs.nixlore.dev>
In-Reply-To: <86070.patch.72716b7a6fd4@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.patch.72716b7a6fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r415921164
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitin/default.nix b/pkgs/applications/version-management/git-and-tools/gitin/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libgit2 }:

This one is up for your taste, but there's an unwritten convention agreed by some people to use:

```suggestion
{ stdenv
, buildGoPackage
, fetchFromGitHub
, pkgconfig
, libgit2
}:
```

This makes future diffs easier to read but it's not such a big deal.

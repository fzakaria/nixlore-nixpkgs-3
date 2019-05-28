From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Tue, 28 May 2019 01:29:13 +0000
Message-ID: <62113.rc287903517@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.6ec21ea3d4ed@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.6ec21ea3d4ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r287903517
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiecore/default.nix b/pkgs/tools/networking/pixiecore/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
> +
> +buildGoPackage rec {
> +  name = "netboot-unstable-${version}";
> +  version = "2019-02-14";

Please set to
```
pname = "netboot";
version = "unstable-2019-02-14";
```
Then `name` will be taken care of for you.

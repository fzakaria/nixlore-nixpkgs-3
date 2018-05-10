From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Get rid of `*Platform.arch`
Date: Thu, 10 May 2018 18:04:30 +0000
Message-ID: <40270.rc187410694@nixpkgs.nixlore.dev>
In-Reply-To: <40270.rc187322268@nixpkgs.nixlore.dev>
References: <40270@nixpkgs.nixlore.dev> <40270.rc187322268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40270#discussion_r187410694
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
> @@ -118,7 +118,7 @@ let
>          "--cross-prefix=${stdenv.cc.targetPrefix}"
>          "--enable-cross-compile"
>          "--target_os=linux"
> -        "--arch=${hostPlatform.arch}"
> +        "--arch=${hostPlatform.parsed.cpu.name}"

In trying to reconcile `crossSystem`, `system`, `platform`, and @nbp's previously-dead parsing code, yes I had to find some awkward unused namespace at first to avoid breaking things. (`hostPlatform.arch` is inconsistent, but closer to `hostPlatform.platform.gcc.arch`.) Once I do changes like this, I get closer to being able to drop the `parsed` and move everything up a level.

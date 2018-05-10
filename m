From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Get rid of `*Platform.arch`
Date: Thu, 10 May 2018 13:00:34 +0000
Message-ID: <40270.rc187322268@nixpkgs.nixlore.dev>
In-Reply-To: <40270.patch.a02be2bd85b3@nixpkgs.nixlore.dev>
References: <40270@nixpkgs.nixlore.dev> <40270.patch.a02be2bd85b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40270#discussion_r187322268
X-GitHub-Login: dezgeg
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

Why do these attribute names contain "parsed"? Doesn't make much sense to me.

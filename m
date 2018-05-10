From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Get rid of `*Platform.arch`
Date: Thu, 10 May 2018 12:58:58 +0000
Message-ID: <40270.rc187321874@nixpkgs.nixlore.dev>
In-Reply-To: <40270.patch.a02be2bd85b3@nixpkgs.nixlore.dev>
References: <40270@nixpkgs.nixlore.dev> <40270.patch.a02be2bd85b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40270#discussion_r187321874
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -11,36 +11,31 @@ rec {
> [...]
>      fpu = "vfp";
>      platform = platforms.raspberrypi;
>    };
>  
>    armv7l-hf-multiplatform = rec {
> -    config = "arm-unknown-linux-gnueabihf";
> -    arch = "armv7-a";
> +    config = "armv7a-unknown-linux-gnueabihf";

This change doesn' seem related and how do you know this doesn't break something?

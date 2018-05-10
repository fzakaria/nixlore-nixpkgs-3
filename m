From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Get rid of `*Platform.arch`
Date: Thu, 10 May 2018 18:07:47 +0000
Message-ID: <40270.rc187411567@nixpkgs.nixlore.dev>
In-Reply-To: <40270.rc187321874@nixpkgs.nixlore.dev>
References: <40270@nixpkgs.nixlore.dev> <40270.rc187321874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40270#discussion_r187411567
X-GitHub-Login: Ericson2314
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

It is related in that all the `parsed.cpu.name` stuff would get `arm` instead of `armv7-a`. This is a different string but at least means the same thing. If those build systems just pass `--arch` right to `gcc` with `-march` or whatever, then we should have them use `hostPlatform.platform.gcc.arch` instead of `hostPlatform.parsed.cpu.name`.

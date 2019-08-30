From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Fri, 30 Aug 2019 20:14:43 +0000
Message-ID: <58715.rc319660767@nixpkgs.nixlore.dev>
In-Reply-To: <58715.rc280557873@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev> <58715.rc280557873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#discussion_r319660767
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ ];
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = stdenv.hostPlatform.isMusl;

@domenkozar sorry for delay.

I've rebased the series on top of master. I don't know anything about Hydra. What I can say is that:

1) before the bump, default.nix had tests disabled;
2) before the bump, unstable.nix had tests enabled for !darwin;
3) after bump, I still can't pass the tests for default.nix but that's not regression;
4) it's unclear to me how to build the unstable.nix version instead of default.nix but I assumed that the exact same package should behave the same for default and stable (perhaps that's wrong assumption).

I wanted to check that tests still fail with unstable before the series and tried:

```
[ihar@dell:~/git/nixpkgs]$ nix-build . -A patchelf-0.10-pre-20190328
error: attribute 'patchelf-0' in selection path 'patchelf-0.10-pre-20190328' not found
```

Ideas how to build it?

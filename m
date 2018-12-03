From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add disable core optimizations
Date: Mon, 03 Dec 2018 17:55:11 +0000
Message-ID: <51464.rc238372933@nixpkgs.nixlore.dev>
In-Reply-To: <51464.rc238367173@nixpkgs.nixlore.dev>
References: <51464@nixpkgs.nixlore.dev> <51464.rc238367173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51464#discussion_r238372933
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -259,6 +259,9 @@ rec {
>     */
>    buildStrictly = pkg: buildFromSdist (failOnAllWarnings pkg);
>  
> +  /* Disable core optimizations, significantly speeds up build time */
> +  disableCoreOpts = pkg: appendConfigureFlags pkg ["--ghc-options=-O0"];

@peti, I've never seen that flag, it must not be documented.
```
 ghc --show-options | grep disable
```
Am I missing something?

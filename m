From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Mon, 30 Jan 2017 02:33:35 +0000
Message-ID: <21268.rc98373762@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r98373762
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -65,7 +65,7 @@ let
>    splicedPackages =
>      if actuallySplice
>      then splicer defaultBuildScope defaultRunScope
> -    else pkgs // pkgs.xorg;
> +    else import ./build-wrappers.nix pkgs // pkgs.xorg;

I believe this should be
```nix
import ./build-wrappers.nix (pkgs // pkgs.xorg)
```

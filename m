From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 06:32:27 +0000
Message-ID: <44186.rc205962424@nixpkgs.nixlore.dev>
In-Reply-To: <44186.patch.c391bd3dd31c@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev> <44186.patch.c391bd3dd31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#discussion_r205962424
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
> @@ -36,22 +37,22 @@ let
> [...]
>      esac
>      shift
>  done
>    '';
>  
>    xcrun = writeText "xcrun" ''
> -#!/usr/bin/env sh
> +#!${bash}/bin/sh

you can use `stdenv.shell`

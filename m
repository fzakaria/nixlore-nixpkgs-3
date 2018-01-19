From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apparmor: updating utilities to fresh python
Date: Fri, 19 Jan 2018 18:37:36 +0000
Message-ID: <34049.rc162698986@nixpkgs.nixlore.dev>
In-Reply-To: <34049.rc162687311@nixpkgs.nixlore.dev>
References: <34049@nixpkgs.nixlore.dev> <34049.rc162687311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34049#discussion_r162698986
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -2,13 +2,16 @@
> [...]
>  , perl
>  , swig
> +, ncurses
>  , pam
>  }:
>  
>  let
> +  python = python3Packages.python;

Done, `pkgs.python3` and `pkgs.python3Packages.python` are redundant, didn't know about that. This is confusing a little bit :)

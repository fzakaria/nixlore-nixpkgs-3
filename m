From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.32.1 -> 0.33.0
Date: Fri, 21 Feb 2020 17:07:09 +0000
Message-ID: <80390.rc382699857@nixpkgs.nixlore.dev>
In-Reply-To: <80390.patch.a0dae99f90d8@nixpkgs.nixlore.dev>
References: <80390@nixpkgs.nixlore.dev> <80390.patch.a0dae99f90d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80390#discussion_r382699857
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -102,6 +98,8 @@ let
>  
>      makeFlags = [
>        "CRYSTAL_CONFIG_VERSION=${version}"
> +      # FIXME: not sure if this is the best idea

Why not? LGTM. The alternative is to set a writable `HOME`.

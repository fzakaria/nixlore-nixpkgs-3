From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: PCRE and LUA support as configurable options
Date: Thu, 23 Mar 2017 22:02:21 +0000
Message-ID: <24248.rc107795021@nixpkgs.nixlore.dev>
In-Reply-To: <24248.patch.34f3db275674@nixpkgs.nixlore.dev>
References: <24248@nixpkgs.nixlore.dev> <24248.patch.34f3db275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24248#discussion_r107795021
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2212,7 +2212,12 @@ with pkgs;
>  
>    h2 = callPackage ../servers/h2 { };
>  
> -  haproxy = callPackage ../tools/networking/haproxy { };
> +  haproxy = callPackage ../tools/networking/haproxy {
> +    useLua = if stdenv.isDarwin then false else true;
> +    lua = if stdenv.isDarwin then null else lua5_3;

the conditional is not needed here

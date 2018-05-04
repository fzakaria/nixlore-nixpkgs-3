From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Fri, 04 May 2018 03:54:42 +0000
Message-ID: <39420.rc185986913@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc185943679@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc185943679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185986913
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
> @@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0hkdzc71pdnscbpdpgwljcchiyancarldjyd0w609sy18bky833x";
>    };
>  
> +  makeFlags = "CC=${stdenv.cc.targetPrefix}cc";

The same here.

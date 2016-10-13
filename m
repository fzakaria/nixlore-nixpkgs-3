From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: disable format hardening
Date: Thu, 13 Oct 2016 19:39:03 +0000
Message-ID: <19495.rc83294937@nixpkgs.nixlore.dev>
In-Reply-To: <19495.rc83113549@nixpkgs.nixlore.dev>
References: <19495@nixpkgs.nixlore.dev> <19495.rc83113549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19495#discussion_r83294937
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # darwin build fails with format hardening since v7.12
> +  hardeningDisable = [ "format" ];

Allright, hopefully we don't need it anymore with the next version.

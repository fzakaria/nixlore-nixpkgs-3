From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: disable format hardening
Date: Wed, 12 Oct 2016 22:36:23 +0000
Message-ID: <19495.rc83113549@nixpkgs.nixlore.dev>
In-Reply-To: <19495.patch.c5a772815266@nixpkgs.nixlore.dev>
References: <19495@nixpkgs.nixlore.dev> <19495.patch.c5a772815266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19495#discussion_r83113549
X-GitHub-Login: copumpkin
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

Perhaps make that conditional on `isDarwin`? Might as well use the hardening where we can.

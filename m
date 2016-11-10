From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: fix segfaults, add selinux capability
Date: Thu, 10 Nov 2016 13:20:27 +0000
Message-ID: <20305.rc87392028@nixpkgs.nixlore.dev>
In-Reply-To: <20305.patch.d1dba6e08338@nixpkgs.nixlore.dev>
References: <20305@nixpkgs.nixlore.dev> <20305.patch.d1dba6e08338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20305#discussion_r87392028
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -34,13 +34,19 @@ stdenv.mkDerivation rec {
>      sha256 = "0cwgyiyymnx4xdg99dm2drfxcyhy2jmyf0rkr9fwj9mwwf77kwhr";
>    };
>  
> -  patches = lib.optional stdenv.isDarwin ./at-fdcwd.patch;
> +  patches = (lib.optional stdenv.isDarwin ./at-fdcwd.patch) ++ [

If these patches are available from a stable URL, e.g. cgit, I think it's usually preferred to `fetchurl` them from there.

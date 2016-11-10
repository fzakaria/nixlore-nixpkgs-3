From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: fix segfaults, add selinux capability
Date: Thu, 10 Nov 2016 15:01:48 +0000
Message-ID: <20305.rc87410669@nixpkgs.nixlore.dev>
In-Reply-To: <20305.rc87392028@nixpkgs.nixlore.dev>
References: <20305@nixpkgs.nixlore.dev> <20305.rc87392028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20305#discussion_r87410669
X-GitHub-Login: bendlas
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

Ok, I updated the commit.

From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:35:58 +0000
Message-ID: <21268.rc96100454@nixpkgs.nixlore.dev>
In-Reply-To: <21268.r16678743@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.r16678743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96100454
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
> @@ -71,7 +73,7 @@ let
>    gnumake = pkgs.gnumake.crossDrv;
>    patch = pkgs.patch.crossDrv;
>    patchelf = pkgs.patchelf.crossDrv;
> -  gcc = pkgs.gcc.cc.crossDrv;
> +  gcc = pkgs.gcc.crossDrv.cc;

No need to change anything in this commit for this, but can you explain why these are different and why we want this variant instead of the old one?

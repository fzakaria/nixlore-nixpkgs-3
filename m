From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Sat, 14 Jul 2018 20:14:12 +0000
Message-ID: <43494.rc202524268@nixpkgs.nixlore.dev>
In-Reply-To: <43494.patch.fb130874fdcb@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev> <43494.patch.fb130874fdcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#discussion_r202524268
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
> @@ -0,0 +1,34 @@
> +{ clipnotify, makeWrapper, xsel, dmenu2, utillinux, gawk, stdenv, fetchFromGitHub, lib }:
> +let
> +  makeBinPath = pkgs: lib.concatStringsSep ":" (map (pkg: "${lib.getBin pkg}/bin") pkgs);

Why write this yourself? Please use `lib.makeBinPath` instead.

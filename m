From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Mon, 20 Jan 2020 21:04:59 +0000
Message-ID: <75680.rc368725319@nixpkgs.nixlore.dev>
In-Reply-To: <75680.rc368430667@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.rc368430667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368725319
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
> @@ -1,5 +1,6 @@
>  { pkgs, lib }:
>  
>  lib.makeScope pkgs.newScope (self: with self; {
> -  xapps = callPackage ./xapps {};
> +  cjs = callPackage ./cjs { };

The problem is that there are things that depend on cjs. As far as I understand it, we'd have to do this for every package that uses cjs as well.

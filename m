From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: 57 -> 58
Date: Tue, 07 Apr 2020 05:45:10 +0000
Message-ID: <84539.rc404548916@nixpkgs.nixlore.dev>
In-Reply-To: <84539.rc404504538@nixpkgs.nixlore.dev>
References: <84539@nixpkgs.nixlore.dev> <84539.rc404504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84539#discussion_r404548916
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mksh/default.nix b/pkgs/shells/mksh/default.nix
> @@ -1,26 +1,29 @@
>  { stdenv, fetchurl }:
>  
> +with stdenv.lib;

I prefer that way. So many times I needed all `stdenv.lib` functions readily available in other packages, then I started to declare it before everything.

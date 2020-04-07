From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: 57 -> 58
Date: Tue, 07 Apr 2020 05:49:45 +0000
Message-ID: <84539.rc404550380@nixpkgs.nixlore.dev>
In-Reply-To: <84539.rc404504538@nixpkgs.nixlore.dev>
References: <84539@nixpkgs.nixlore.dev> <84539.rc404504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84539#discussion_r404550380
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mksh/default.nix b/pkgs/shells/mksh/default.nix
> @@ -1,26 +1,29 @@
>  { stdenv, fetchurl }:
>  
> +with stdenv.lib;

IMHO, that's not a valid reason to move it. No reason to give it a larger scope than necessary.

If this package ever needs `lib` functions readily available, you can add `lib` to the arguments list and use `lib.optional`, for example, instead of `stdenv.lib.optional`.

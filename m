From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mksh: 57 -> 58
Date: Tue, 07 Apr 2020 02:47:42 +0000
Message-ID: <84539.rc404504538@nixpkgs.nixlore.dev>
In-Reply-To: <84539.patch.5afd69827162@nixpkgs.nixlore.dev>
References: <84539@nixpkgs.nixlore.dev> <84539.patch.5afd69827162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84539#discussion_r404504538
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mksh/default.nix b/pkgs/shells/mksh/default.nix
> @@ -1,26 +1,29 @@
>  { stdenv, fetchurl }:
>  
> +with stdenv.lib;

Not that it impacts the package, but why did you move this up here instead of keeping it down below, with what it's used for? It doesn't look like anything else needs `stdenv.lib` available...

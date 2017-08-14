From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 10.55 -> 10.60
Date: Mon, 14 Aug 2017 12:51:02 +0000
Message-ID: <28256.rc132942227@nixpkgs.nixlore.dev>
In-Reply-To: <28256.patch.fb5dc68b5b02@nixpkgs.nixlore.dev>
References: <28256@nixpkgs.nixlore.dev> <28256.patch.fb5dc68b5b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28256#discussion_r132942227
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7245,7 +7245,7 @@ let self = _self // overrides; _self = with self; {
>  
>        license = with licenses; [ gpl1Plus /* or */ artistic2 ];
>  
> -      maintainers = [ ];
> +      maintainers = [ kiloreux ];

Your maintainer entry is not in scope here like this: https://travis-ci.org/NixOS/nixpkgs/jobs/264326247#L548

It is in `lib.maintainers`, so as we're in a `with stdenv.lib;` you could either use `[ maintainers.kiloreux ]` or `with maintainers; [ kiloreux ]`.

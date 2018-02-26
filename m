From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Mon, 26 Feb 2018 17:11:15 +0000
Message-ID: <35520.rc170665990@nixpkgs.nixlore.dev>
In-Reply-To: <35520.rc170440568@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.rc170440568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170665990
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -135,6 +135,8 @@ let
>        inherit overrides;
>  
>        inherit cc;
> +
> +      isCross = targetPlatform != buildPlatform;

@Ericson2314 I'm really not a huge fan of making things more verbose and annoying for this kind of case... If we really need to have a more stringent review in these cases, maybe we can have Ofborg ping some nixpkgs-cross-committers group when `stdenv.isCross` is added to some file? @grahamc ?

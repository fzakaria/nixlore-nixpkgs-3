From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Sun, 25 Feb 2018 03:52:59 +0000
Message-ID: <35520.rc170440568@nixpkgs.nixlore.dev>
In-Reply-To: <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170440568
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

@Ericson2314 FYI

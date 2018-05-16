From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Wed, 16 May 2018 17:44:51 +0000
Message-ID: <40393.rc188713680@nixpkgs.nixlore.dev>
In-Reply-To: <40393.rc187785082@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.rc187785082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r188713680
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,14 +1,18 @@
>  { stdenv, appleDerivation }:
>  
>  appleDerivation {
> -  preConfigure = "cd libiconv";
> +  preConfigure = "cd libiconv" #TODO: This `cd` should be in postUnpack, not preConfigure; otherwise, autoreconfHook breaks

You could do `hostPlatofrm.isiOS`. This is already a Darwin-specific version of libiconv.

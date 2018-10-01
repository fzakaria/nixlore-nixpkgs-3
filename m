From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Mon, 01 Oct 2018 19:44:35 +0000
Message-ID: <44077.rc221732604@nixpkgs.nixlore.dev>
In-Reply-To: <44077.patch.5ebf16dc9e20@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev> <44077.patch.5ebf16dc9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#discussion_r221732604
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
> @@ -33,21 +33,25 @@ let
> [...]
>      cmake
>      curl
> -    perl
> -    makeWrapper
>      eigen
>      glew
> +    gtest
> +    makeWrapper

This should be in `nativeBuildInputs` since it is only used at build time, never at runtime.

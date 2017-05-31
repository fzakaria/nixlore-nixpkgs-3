From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-app-engine-go-sdk: fix error on macOS
Date: Wed, 31 May 2017 21:14:34 +0000
Message-ID: <26276.rc119475681@nixpkgs.nixlore.dev>
In-Reply-To: <26276.patch.682b0ec0e101@nixpkgs.nixlore.dev>
References: <26276@nixpkgs.nixlore.dev> <26276.patch.682b0ec0e101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26276#discussion_r119475681
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
> @@ -1,7 +1,9 @@
> -{ stdenv, fetchzip, python27, python27Packages }:
> +{ stdenv, fetchzip, python27, python27Packages, makeWrapper }:
>  
>  assert stdenv.system == "x86_64-linux" || stdenv.system == "x86_64-darwin";

this assert probably shouldn't be here

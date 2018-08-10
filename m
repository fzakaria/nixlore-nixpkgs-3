From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 17:12:56 +0000
Message-ID: <44847.rc209327211@nixpkgs.nixlore.dev>
In-Reply-To: <44847.rc209168030@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev> <44847.rc209168030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#discussion_r209327211
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -1,7 +1,8 @@
>  { callPackage, fetchurl }:
>  
> -callPackage ./build.nix {
> +callPackage ./build.nix rec {
>    version = "4.8.9";
> +  git-version = "v${version}";

No problem. I understand your concerns. Here is an updated version where only the unstable build has the git-version, and only in a comment.

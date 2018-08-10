From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil
Date: Fri, 10 Aug 2018 16:59:36 +0000
Message-ID: <44847.rc209323732@nixpkgs.nixlore.dev>
In-Reply-To: <44847.rc209168030@nixpkgs.nixlore.dev>
References: <44847@nixpkgs.nixlore.dev> <44847.rc209168030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44847#discussion_r209323732
X-GitHub-Login: xeji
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

Thank you for explaining. While I understand your intentions, unused code tends to confuse people and make packages harder to maintain - you might not be the only one modifying these  in the future. So please remove the unused code but feel free to add your comments.

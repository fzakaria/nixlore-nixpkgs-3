From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix1: fix `perl-bindings` build
Date: Fri, 08 Feb 2019 18:03:00 +0000
Message-ID: <55146.rc255177619@nixpkgs.nixlore.dev>
In-Reply-To: <55146.rc255151714@nixpkgs.nixlore.dev>
References: <55146@nixpkgs.nixlore.dev> <55146.rc255151714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55146#discussion_r255177619
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -110,9 +110,7 @@ let
>          outputsToInstall = [ "out" "man" ];
>        };
>  
> -      passthru = {
> -        inherit fromGit;
> -
> +      passthru = { inherit fromGit; } // (if includesPerl then { perl-bindings = nix; } else {
>          perl-bindings = stdenv.mkDerivation {

done.

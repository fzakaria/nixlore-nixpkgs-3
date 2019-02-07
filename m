From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix1: fix `perl-bindings` build
Date: Thu, 07 Feb 2019 09:49:50 +0000
Message-ID: <55146.rc254609207@nixpkgs.nixlore.dev>
In-Reply-To: <55146.patch.8092ca8312c5@nixpkgs.nixlore.dev>
References: <55146@nixpkgs.nixlore.dev> <55146.patch.8092ca8312c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55146#discussion_r254609207
X-GitHub-Login: alyssais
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
> +      passthru = { inherit fromGit; } // (if (!buildPerl) then { perl-bindings = nix; } else {

How about `!includesPerl` rather than `buildPerl`? `buildPerl` to me sounds like an optional feature rather than a description of the package.

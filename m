From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix1: fix `perl-bindings` build
Date: Thu, 07 Feb 2019 13:05:30 +0000
Message-ID: <55146.rc254672795@nixpkgs.nixlore.dev>
In-Reply-To: <55146.rc254609207@nixpkgs.nixlore.dev>
References: <55146@nixpkgs.nixlore.dev> <55146.rc254609207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55146#discussion_r254672795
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
> +      passthru = { inherit fromGit; } // (if (!buildPerl) then { perl-bindings = nix; } else {

indeed. That naming is far better :+1:

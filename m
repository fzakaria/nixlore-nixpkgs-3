From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 16:46:25 +0000
Message-ID: <19973.rc85643783@nixpkgs.nixlore.dev>
In-Reply-To: <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev> <19973.patch.a7c98d4544d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#discussion_r85643783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -34,7 +38,7 @@ in stdenv.mkDerivation {
>  
>    name = "nodejs-${version}";
>  
> -  configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ] ++ extraConfigFlags;
> +  configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps) ++ [ "--without-dtrace" ] ++ extraConfigFlags ++ [ npmFlag ];

Perhaps `++ npmFlags` and have `npmFlags = lib.optional ...`, so that there isn't that strange empty string added?

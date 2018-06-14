From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some overrideDerivation cleanups
Date: Thu, 14 Jun 2018 20:18:50 +0000
Message-ID: <41732.rc195557749@nixpkgs.nixlore.dev>
In-Reply-To: <41732.rc194678683@nixpkgs.nixlore.dev>
References: <41732@nixpkgs.nixlore.dev> <41732.rc194678683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41732#discussion_r195557749
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -3,32 +3,23 @@ rec {
> [...]
>    luajit = luajit_2_1;
>  
> -  luajit_2_0 = generic {
> +  luajit_2_0 = (generic {
>      version = "2.0.5";
>      isStable = true;
>      sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
> -  } // {

I agree. @Infinisil can you adjust it as shown by @danbst?

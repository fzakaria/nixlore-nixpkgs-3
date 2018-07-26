From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Thu, 26 Jul 2018 17:56:34 +0000
Message-ID: <44083.rc205548598@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc205054762@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc205054762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205548598
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -14,8 +14,15 @@ let
>      outputs = [ "out" "lib" "doc" "man" ];
>      setOutputFlags = false; # $out retains configureFlags :-/
>  
> +    combinedLibXML2 = symlinkJoin {

If you pass it as a `buildInput`, its dev outputs will be passed with the headers, and the `-L` to the libs added by cc-wrapper will probably leave the configure script unable to notice the difference. If you make it just a nativeBuildInput you will not get the `-L`.

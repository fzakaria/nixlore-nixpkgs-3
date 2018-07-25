From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 25 Jul 2018 10:12:35 +0000
Message-ID: <44083.rc205054762@nixpkgs.nixlore.dev>
In-Reply-To: <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.patch.f539c300954a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205054762
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -14,8 +14,15 @@ let
>      outputs = [ "out" "lib" "doc" "man" ];
>      setOutputFlags = false; # $out retains configureFlags :-/
>  
> +    combinedLibXML2 = symlinkJoin {

Hmm, why is this needed? Why doesn`t 

````
nativeBuildInputs = [ libxml2 ];
````
work?

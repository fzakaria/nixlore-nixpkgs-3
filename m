From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 25 Jul 2018 11:17:00 +0000
Message-ID: <44083.rc205070372@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc205054762@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc205054762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205070372
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -14,8 +14,15 @@ let
>      outputs = [ "out" "lib" "doc" "man" ];
>      setOutputFlags = false; # $out retains configureFlags :-/
>  
> +    combinedLibXML2 = symlinkJoin {

Possibly, but I just realised that the upstream broke cross-compilation capability, possibly due to #44068 by @Ericson2314. I will close this PR for now.

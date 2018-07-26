From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Thu, 26 Jul 2018 12:47:58 +0000
Message-ID: <44083.rc205441779@nixpkgs.nixlore.dev>
In-Reply-To: <44083.rc205054762@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev> <44083.rc205054762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#discussion_r205441779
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

@dezgeg I tried. However, the `configure` of `postgresql` expects the `libxml2` path to contain both its headers and its static libraries.

We would either patch the `configure`, or just supply the combined `libxml2`.

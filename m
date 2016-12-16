From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add Darwin support
Date: Fri, 16 Dec 2016 17:09:57 +0000
Message-ID: <21210.rc92848893@nixpkgs.nixlore.dev>
In-Reply-To: <21210.patch.4661689a4961@nixpkgs.nixlore.dev>
References: <21210@nixpkgs.nixlore.dev> <21210.patch.4661689a4961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21210#discussion_r92848893
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/riak-cs/stanchion.nix b/pkgs/servers/nosql/riak-cs/stanchion.nix
> @@ -1,11 +1,12 @@
> [...]
> +{ stdenv, lib, fetchurl, unzip, erlang, git, wget, which, pam, coreutils, riak 
> +, Carbon ? null, Cocoa ? null }:
>  
>  stdenv.mkDerivation rec {
>    name = "stanchion-2.1.1";
>  
>    buildInputs = [
>      which unzip erlang pam git wget

I generally prefer not to add null packages to `buildInputs` since they can't be used in strings and such.

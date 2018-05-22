From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: fix up text, maintainer, and version
Date: Tue, 22 May 2018 00:55:54 +0000
Message-ID: <40903.rc189752181@nixpkgs.nixlore.dev>
In-Reply-To: <40903.patch.8d575415ad6c@nixpkgs.nixlore.dev>
References: <40903@nixpkgs.nixlore.dev> <40903.patch.8d575415ad6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40903#discussion_r189752181
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -5,8 +5,7 @@ assert stdenv.lib.versionAtLeast kernel.version "3.10";
>  
>  stdenv.mkDerivation rec {
>    name = "wireguard-${version}";
> -  version = "0.0.20180514";
> -
> +  inherit (wireguard-tools) version;
>    inherit (wireguard-tools) src;

you can just inherit both in the same line.

From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent: Make OpenSSL dependency optional
Date: Mon, 18 Sep 2017 14:24:52 +0000
Message-ID: <29522.rc139437439@nixpkgs.nixlore.dev>
In-Reply-To: <29522.patch.42a8ac1b711e@nixpkgs.nixlore.dev>
References: <29522@nixpkgs.nixlore.dev> <29522.patch.42a8ac1b711e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29522#discussion_r139437439
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, fetchurl, openssl, findutils }:
> +{
> +  stdenv, fetchurl, findutils,

This formatting is a bit unusual. Typically the comma is at the beginning of the line. Something like
```
{ stdenv, fetchurl, findutils
, enableOpenssl ? true, openssl
}:

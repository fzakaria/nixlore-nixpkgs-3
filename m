From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools, apple libiconv: Apple clean up for iOS cross
Date: Wed, 02 May 2018 02:52:49 +0000
Message-ID: <39844.rc185383329@nixpkgs.nixlore.dev>
In-Reply-To: <39844.patch.62fd669ab709@nixpkgs.nixlore.dev>
References: <39844@nixpkgs.nixlore.dev> <39844.patch.62fd669ab709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39844#discussion_r185383329
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, appleDerivation }:
> +{ stdenv, appleDerivation, autoreconfHook }:
>  
>  appleDerivation {
> -  preConfigure = "cd libiconv";
> +  postPatch = "cd libiconv";

Probably safer to do this:

postUnpack = "sourceRoot=$sourceRoot/libiconv";

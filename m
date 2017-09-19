From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] cc-wrapper, cc-wrapper-old: Simplify shell logic
Date: Tue, 19 Sep 2017 05:51:56 +0000
Message-ID: <29550.rc139602060@nixpkgs.nixlore.dev>
In-Reply-To: <29550@nixpkgs.nixlore.dev>
References: <29550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29550#discussion_r139602060
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -86,7 +86,8 @@ stdenv.mkDerivation {
>  
>    preferLocalBuild = true;
>  
> -  inherit cc shell libc_bin libc_dev libc_lib binutils_bin coreutils_bin;
> +  inherit cc libc_bin libc_dev libc_lib binutils_bin coreutils_bin;
> +  shell = getBin shell + stdenv.lib.optionalString (stdenv ? shellPath) stdenv.shellPath;

Ditto

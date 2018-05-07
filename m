From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 19:05:41 +0000
Message-ID: <40139.rc186517997@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc186516219@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc186516219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186517997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -300,7 +305,7 @@ stdenv.mkDerivation {
>  
>    inherit dynamicLinker expand-response-params;
>  
> -  # for substitution in utils.sh
> +  # for substitution in utils.bash

Virtually all our stuff is bash-only. Given we're not on MS-DOS with max-3 file extensions, I figure it's best to be honest on use `.bash` not `.sh` :D. More seriously, editors highlight better with `.bash`: emacs will at least check the shebang, but many of these hook files don't have one.

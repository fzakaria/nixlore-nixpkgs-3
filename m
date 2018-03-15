From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 15 Mar 2018 02:18:26 +0000
Message-ID: <37012.rc174661282@nixpkgs.nixlore.dev>
In-Reply-To: <37012.patch.0a2ef0435973@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.patch.0a2ef0435973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r174661282
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
>    buildInputs = stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
>  
>    setupHook = ./gettext-setup-hook.sh;
> +  gettextNeedsLdflags = !hostPlatform.libc != "glibc";

double negation :)

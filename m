From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 15 Mar 2018 17:56:13 +0000
Message-ID: <37012.rc174875509@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc174661282@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc174661282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r174875509
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -49,6 +49,7 @@ stdenv.mkDerivation rec {
>    buildInputs = stdenv.lib.optional (!stdenv.isLinux && !hostPlatform.isCygwin) libiconv;
>  
>    setupHook = ./gettext-setup-hook.sh;
> +  gettextNeedsLdflags = !hostPlatform.libc != "glibc";

Thanks! Does this make sense to you though? It's an ugly variable name but it looks like the easiest way to check glibc in a setup-hook.

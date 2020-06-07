From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sun, 07 Jun 2020 15:02:25 +0000
Message-ID: <88012.rc436372385@nixpkgs.nixlore.dev>
In-Reply-To: <88012.rc433515142@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.rc433515142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r436372385
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> +{ stdenv, lib, fetchgit, makeDesktopItem, pkgconfig, makeWrapper
> +# Build
> +, python2, autoconf213, yasm, perl, ccache
> +, unzip, gnome2, gnum4
> +
> +# Runtime

It is easier for me to follow dependencies in https://git.nuegia.net/webbrowser.git/tree/BUILD by doing this. And you said that you could figure out which derivations are needed at build time and at runtime by looking in buildInputs and nativeBuildInputs, but as you see this isn't the case. You may think those comments are "amateurish" but they personnally help me in organizing the derivation. So I won't remove them, since they really don't change anything.

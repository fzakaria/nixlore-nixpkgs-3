From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] German Dictionary for Hunspell
Date: Fri, 02 Mar 2018 13:49:55 +0000
Message-ID: <36155.rc171851072@nixpkgs.nixlore.dev>
In-Reply-To: <36155.rc171758326@nixpkgs.nixlore.dev>
References: <36155@nixpkgs.nixlore.dev> <36155.rc171758326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36155#discussion_r171851072
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ispell/default.nix b/pkgs/tools/text/ispell/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, fetchurl, bison, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ispell-3.3.02";

Yes.  The reason why I did not try to use the newest one is that ispell here is only used as a build dependency for the dictionary.  So I basically stuck to the version that someone else deemed working.

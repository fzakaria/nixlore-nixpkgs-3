From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: init at 4.2.0
Date: Fri, 26 Apr 2019 21:58:03 +0000
Message-ID: <60218.rc279115279@nixpkgs.nixlore.dev>
In-Reply-To: <60218.rc279110818@nixpkgs.nixlore.dev>
References: <60218@nixpkgs.nixlore.dev> <60218.rc279110818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60218#discussion_r279115279
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/epubcheck/default.nix b/pkgs/tools/text/epubcheck/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchzip
> +, jre, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "epubcheck";
> +  version = "4.2.0";
> +
> +  src = fetchzip {

The source files aren't compiled and it doesn't seem like it's easy to create java based derivations.

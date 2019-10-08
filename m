From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: cross compile support
Date: Tue, 08 Oct 2019 07:22:43 +0000
Message-ID: <58042.rc332365866@nixpkgs.nixlore.dev>
In-Reply-To: <58042.rc268059599@nixpkgs.nixlore.dev>
References: <58042@nixpkgs.nixlore.dev> <58042.rc268059599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58042#discussion_r332365866
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -41,14 +42,24 @@ let
> [...]
> -  nativeBuildInputs = [ autoreconfHook makeWrapper perl gnum4 libxslt libxml2 ];
> +  nativeBuildInputs = [
> +    buildPackages.autoreconfHook
> +    buildPackages.makeWrapper
> +    buildPackages.perl
> +    buildPackages.gnum4
> +    buildPackages.libxslt
> +    buildPackages.libxml2

> Can we do everything but xslt leaving a TODO?

Am I right if I think it then will work already with erlang_nox?

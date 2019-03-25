From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: cross compile support
Date: Mon, 25 Mar 2019 19:06:32 +0000
Message-ID: <58042.rc268806436@nixpkgs.nixlore.dev>
In-Reply-To: <58042.rc268059599@nixpkgs.nixlore.dev>
References: <58042@nixpkgs.nixlore.dev> <58042.rc268059599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58042#discussion_r268806436
X-GitHub-Login: illegalprime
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

@Mic92 just tried it and it doesn't work if I don't explicitly set `buildPackages`, maybe i'm going about this wrong but it seems to not be able to find `perl` if I remove `buildPackages`.

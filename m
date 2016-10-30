From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: no easily conflicting files in top-level (#19872)
Date: Sun, 30 Oct 2016 09:41:45 +0000
Message-ID: <19984.rc85656274@nixpkgs.nixlore.dev>
In-Reply-To: <19984.rc85655814@nixpkgs.nixlore.dev>
References: <19984@nixpkgs.nixlore.dev> <19984.rc85655814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19984#discussion_r85656274
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/groovy/default.nix b/pkgs/development/interpreters/groovy/default.nix
> @@ -15,8 +15,10 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out
> +    mkdir -p $out/share/groovy
>      rm bin/*.bat
> -    mv * $out
> +    mv {bin,conf,embeddable,grooid,indy,lib} $out
> +    mv {licenses,LICENSE,NOTICE} $out/share/groovy

I haven't seen any explicitly stated policy on the matter but I do see some references to `share/doc` in the [Nixpkgs manual](https://nixos.org/nixpkgs/manual/).

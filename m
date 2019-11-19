From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 06:22:11 +0000
Message-ID: <73151.rc347748380@nixpkgs.nixlore.dev>
In-Reply-To: <73151.r318806304@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.r318806304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347748380
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
> @@ -23,4 +23,8 @@ stdenv.mkDerivation (args // {
>    makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
>  
>    autoreconfPhase = "phpize";
> +
> +  preConfigure = ''

Is this step really needed in *all* pecl builds or just a single one? If it's a single one it shouldn't be added globally.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 06:42:29 +0000
Message-ID: <73151.rc347753035@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748380@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347753035
X-GitHub-Login: Izorkin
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

Required to all pecl builds. Checked through nix log.

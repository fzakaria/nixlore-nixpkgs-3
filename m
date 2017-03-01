From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: fix for darwin
Date: Wed, 01 Mar 2017 17:43:13 +0000
Message-ID: <23294.rc103744700@nixpkgs.nixlore.dev>
In-Reply-To: <23294.patch.fff88b814c6b@nixpkgs.nixlore.dev>
References: <23294@nixpkgs.nixlore.dev> <23294.patch.fff88b814c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23294#discussion_r103744700
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
> @@ -57,6 +59,14 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ xz ];
>  
> +  prefixUp = optionalString stdenv.isDarwin ''

I'm pretty sure you can use the `fixDarwinDylibNames` setup hook for this.

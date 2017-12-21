From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 08:08:18 +0000
Message-ID: <32924.rc158216269@nixpkgs.nixlore.dev>
In-Reply-To: <32924.rc158215098@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.rc158215098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158216269
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,59 @@
> [...]
> +  ;
> +
> +  configureFlags = [
> +    "--with-pulse"
> +    "--with-alsa"
> +    "--with-libao"
> +    "--with-oss"
> +    "--with-default-audio-method=\"pulse,alsa,libao,oss\""

It's documented in [the source](http://git.freebsoft.org/?p=speechd.git;a=blob;f=INSTALL;h=cb073c6eaf934c56cc949d11f4cbe287f2110e62;hb=HEAD). It will automatically fallback from left to right.

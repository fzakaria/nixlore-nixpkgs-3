From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 18:57:30 +0000
Message-ID: <36133.rc171349069@nixpkgs.nixlore.dev>
In-Reply-To: <36133.patch.6ee7d2bcb251@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev> <36133.patch.6ee7d2bcb251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#discussion_r171349069
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,23 +1,33 @@
> [...]
> +, libgpgerror
> +, libmicrohttpd
> +, libyubikey
> +, qtbase
> +, qtx11extras
> +, yubikey-personalization
> +, zlib
>  , withKeePassHTTP ? true

This is missing options for `withKeePassBrowser` (requires a new dependency on `libsodium`), `withNetworking`, and `withSSHAgent` and their equivalent CMAKE flags.

To preserve the spirit of the existing configuration, `withKeePassBrowser` should likely default to `true`.

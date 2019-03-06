From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Wed, 06 Mar 2019 17:16:08 +0000
Message-ID: <56969.rc263045601@nixpkgs.nixlore.dev>
In-Reply-To: <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev> <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#discussion_r263045601
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -89,15 +99,27 @@ stdenv.mkDerivation rec {
> [...]
>           "--enable-nm"
> -         "--with-nm-ca-dir=/etc/ssl/certs"
> +         "--with-nm-ca-dir=/etc/ssl/certs" ]
> +    # Taken from: https://wiki.strongswan.org/projects/strongswan/wiki/MacOSX
> +    ++ optionals stdenv.isDarwin [
> +      "--disable-systemd"
> +      "--disable-xauth-pam"
> +      "--disable-dependency-tracking"  # from homebrew

This should be supplied by stdenv by default already
